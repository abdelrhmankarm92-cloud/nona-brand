-- نونا براند: سكيما المنتجات على Supabase
-- التشغيل: Supabase Dashboard -> SQL Editor -> الصق الملف ده كله -> Run
-- آمن للتشغيل أكتر من مرة (idempotent)

create table if not exists public.products (
  id uuid primary key default gen_random_uuid(),
  name text not null,
  price numeric not null default 0,
  cat text not null default '',
  description text not null default '',
  sizes text[] not null default '{}',
  img text not null default '',
  sample boolean not null default false,
  sort int not null default 0,
  created_at timestamptz not null default now(),
  updated_at timestamptz not null default now()
);

alter table public.products enable row level security;

drop policy if exists products_read_all on public.products;
drop policy if exists products_owner_insert on public.products;
drop policy if exists products_owner_update on public.products;
drop policy if exists products_owner_delete on public.products;

-- القراءة عامة (المتجر بيقرا المنتجات من غير تسجيل دخول)
create policy products_read_all on public.products for select using (true);

-- الكتابة لصاحب الحساب بس: التوكن لازم يكون Firebase token بتاعه
-- (Supabase -> Authentication -> Third-Party Auth -> Firebase -> nona-brand)
create policy products_owner_insert on public.products for insert
  with check ((auth.jwt() ->> 'sub') = 'ITVswdVZDShm7LrMUw1PQWfGJ3A2'
              or (auth.jwt() ->> 'email') = 'abdelrhmankarm92@gmail.com');

create policy products_owner_update on public.products for update
  using ((auth.jwt() ->> 'sub') = 'ITVswdVZDShm7LrMUw1PQWfGJ3A2'
         or (auth.jwt() ->> 'email') = 'abdelrhmankarm92@gmail.com');

create policy products_owner_delete on public.products for delete
  using ((auth.jwt() ->> 'sub') = 'ITVswdVZDShm7LrMUw1PQWfGJ3A2'
         or (auth.jwt() ->> 'email') = 'abdelrhmankarm92@gmail.com');

-- الصلاحيات على مستوى الجدول: RLS هي اللي بتحمي، والـ grants دي لازمة عشان PostgREST يشتغل
grant select on public.products to anon;
grant select, insert, update, delete on public.products to anon;
grant select, insert, update, delete on public.products to authenticated;

-- عينة واحدة من كل نوع عشان المتجر ميبقاش فاضي (بتتشال من اللوحة)
insert into public.products (name, price, cat, description, sizes, sample, sort)
select * from (values
 ('عباية كريمي', 950::numeric, 'abayas', 'كريب خفيف، تفصيل واسع، أكمام طويلة', '{S,M,L,XL}'::text[], true, 1),
 ('عباية زيتي', 1100::numeric, 'abayas', 'قماش سادة مع تطريز بسيط على الصدر', '{M,L,XL}'::text[], true, 2),
 ('فستان بليسيه', 1250::numeric, 'dresses', 'بليسيه ناعم بحزام رفيع، طول تحت الركبة', '{S,M,L}'::text[], true, 3),
 ('فستان ساتان', 1400::numeric, 'dresses', 'ساتان مطفي بلون الورد الهادي', '{S,M,L,XL}'::text[], true, 4),
 ('جاكيت طويل', 1600::numeric, 'jackets', 'جاكيت صوف خفيف، مناسب للبرد', '{M,L}'::text[], true, 5),
 ('جاكيت بليزر', 1350::numeric, 'jackets', 'بليزر محتشم بقصة مستقيمة', '{S,M,L}'::text[], true, 6),
 ('تنورة ماكسي', 750::numeric, 'skirts', 'تنورة واسعة بخصر مطاط، قماش متدفق', '{S,M,L,XL}'::text[], true, 7),
 ('طرحة حرير', 480::numeric, 'scarves', 'حرير طبيعي، أطراف مشغولة يدويًا', '{}'::text[], true, 8),
 ('طرحة شيفون', 320::numeric, 'scarves', 'شيفون خفيف بلون الكريمي', '{}'::text[], true, 9)
) as v(name, price, cat, description, sizes, sample, sort)
where not exists (select 1 from public.products);
