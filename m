Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id BFA09606A31A
	for <linux-mm@archiver.kernel.org>; Wed, 23 Dec 2026 17:37:11 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=CJEIviKU
Received: by kanga.kvack.org (Postfix)
	id B397B6B05B2; Wed, 23 Dec 2026 12:37:10 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id AE93E6B05B3; Wed, 23 Dec 2026 12:37:10 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 9D8486B05B4; Wed, 23 Dec 2026 12:37:10 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0010.hostedemail.com [216.40.44.10])
	by kanga.kvack.org (Postfix) with ESMTP id 77E966B05B2
	for <linux-mm@kvack.org>; Wed, 23 Dec 2026 12:37:10 -0500 (EST)
Received: from smtpin14.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay10.hostedemail.com (Postfix) with ESMTP id E9DB6C0892
	for <linux-mm@kvack.org>; Wed, 23 Dec 2026 17:37:09 +0000 (UTC)
X-FDA: 85575953778.14.D01BCF5
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
	by imf06.hostedemail.com (Postfix) with ESMTP id 6D43C180007
	for <linux-mm@kvack.org>; Wed, 23 Dec 2026 17:36:53 +0000 (UTC)
Authentication-Results: imf06.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=CJEIviKU;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf06.hostedemail.com: domain of yosry@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=yosry@kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1798047419;
	b=SEmrtxGvEXJDg1pqT0tJExm0g/BRJowEEv5A70aivRqseLUhfBQfX6rE40hnQoIU1Gake1
	ZUEQ2iJfhMnNNBz4CmuQp1XGJU16vPHtg7F3meqkmHtIInKPmIc3KDLDeNX/J2AHg48WN6
	EXNaEzYinC0fZ/URE5YrjPUIIEIynG8=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1798047419;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=IphrknYYIvyqXv90Ue15k4Jk3zDS6/VfCb8GW93DS1s=;
	b=wI5NUft4u9WBToPDuoHzyQQ48Uxp8CCd+kHvBWO/oKIEbabbd2pG6HLJcrg2s5lNbTHVWm
	PjpldPIT9x04MH1a5QURVhk6nLdlcjvo5Fl4psudzOTSNAEu3z1mN0vueHCuNLTT+Pswdl
	wByJI84dedmqjhGG1nqPozI5ejFpfdQ=
ARC-Authentication-Results: i=1;
	imf06.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=CJEIviKU;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf06.hostedemail.com: domain of yosry@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=yosry@kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 95BFF44385
	for <linux-mm@kvack.org>; Wed, 23 Dec 2026 17:36:52 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 76B911F00ACA
	for <linux-mm@kvack.org>; Wed, 23 Dec 2026 17:36:52 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798047412;
	bh=IphrknYYIvyqXv90Ue15k4Jk3zDS6/VfCb8GW93DS1s=;
	h=References:In-Reply-To:From:Date:Subject:To:Cc;
	b=CJEIviKUZuYMp0Da99R5apEaAqRqqRDkUoij766ga2QHmzNUBl1SFFofJlhOEeSOF
	 WO5cZXyKjav/jvSP3+gCq6BFz+QfFqOxDNFQe9KSz6N+9xkK90PNx8t9GXdfg4MwA2
	 aCOdfALs0jyPyU3aGUfOzLiSFbBKDMqW1KX7HT7ykk70CJMtmO/qW1cAP2anyvmWrC
	 Gcrxe4wj8iTGaM7UBzB5pO0wywZJL/LNqfh4W0Y+cOgGHtuvn6GSd4dFTOjfPOktM1
	 46+lVMAXKaruPzmwNcnIIVSl7S8bFsEoHTt+h3oNzT7PSmldeJrMo3fZEm5zve2rM5
	 lBJlsjez51/Kw==
Received: by mail-ej1-f51.google.com with SMTP id a640c23a62f3a-c59f95a796eso173560466b.1
        for <linux-mm@kvack.org>; Wed, 23 Dec 2026 09:36:52 -0800 (PST)
X-Forwarded-Encrypted: i=1; AL+hErGl14j+MnleLbbJPBAmCWSRp2P+6hBaBPZQuCRoDK+tlgXrzpQdAUfWppPqrT+Jz5yw8Oa+fDxQ0g==@kvack.org
X-Gm-Message-State: AB4q+uEeBV840tJ/BvALKY9gC5wJoklQlWzCXHPYG676rlH2EwhUdERI
	vy0PWn1U8+nW41AijJnMvjI+MAfyVcdrtOOodMni8pbphaooFuDuzBXaNJI+/MwhUjMqUlvemsM
	NtpYPRaUzheKWL/MROQ96k438eaWCKNY=
X-Received: by 2002:a17:907:d312:b0:c51:8c15:7eba with SMTP id
 a640c23a62f3a-c59ea801d97mr431211666b.16.1798047411328; Wed, 23 Dec 2026
 09:36:51 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <20261223-zswap-max-recheck-v1-0-4303ee403756@samsung.com> <20261223-zswap-max-recheck-v1-2-4303ee403756@samsung.com>
In-Reply-To: <20261223-zswap-max-recheck-v1-2-4303ee403756@samsung.com>
From: Yosry Ahmed <yosry@kernel.org>
Date: Wed, 23 Dec 2026 09:36:38 -0800
X-Gmail-Original-Message-ID: <CAO9r8zO1yE_P8qTEngHMz4TnJm_sqyYhxFGsKG7xR0tmcMWK_g@mail.gmail.com>
X-Gm-Features: Aa3M54qQKBUcvjZ8a2zDLgqYVBRMOcD8IhKuyWIYJg3TAJ4xy01vg91H3T4DW24
Message-ID: <CAO9r8zO1yE_P8qTEngHMz4TnJm_sqyYhxFGsKG7xR0tmcMWK_g@mail.gmail.com>
Subject: Re: [PATCH 2/2] selftests/cgroup: test memory.zswap.max with THP swapout
To: daejun7.park@samsung.com, Nhat Pham <nphamcs@gmail.com>
Cc: Johannes Weiner <hannes@cmpxchg.org>, Andrew Morton <akpm@linux-foundation.org>, 
	Tejun Heo <tj@kernel.org>, =?UTF-8?Q?Michal_Koutn=C3=BD?= <mkoutny@suse.com>, 
	Shuah Khan <shuah@kernel.org>, linux-mm@kvack.org, cgroups@vger.kernel.org, 
	linux-kselftest@vger.kernel.org, linux-kernel@vger.kernel.org, 
	Shakeel Butt <shakeel.butt@linux.dev>, Joanne Koong <joannelkoong@gmail.com>, 
	=?UTF-8?Q?Tom=C3=A1s_Senart?= <ts@perfloop.ai>, 
	Hao Jia <jiahao.kernel@gmail.com>, 
	"Kanchana P. Sridhar" <kanchanapsridhar2026@gmail.com>, pdaejun@gmail.com
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
X-Rspamd-Queue-Id: 6D43C180007
X-Stat-Signature: qku1gzgm5bxtpkmixak45r8m9gamf9ix
X-Rspam-User:
X-Spam-Status: No, score=-17.1 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-Rspamd-Server: rspam08
X-HE-Tag: 1798047413-834497
X-HE-Meta: U2FsdGVkX18ypWlHQPiBW189cfc3Sfhp6PdJ9Slv6QA999QDABbaZfqmdYEOYyCIo2WDrch+spJdoo+4d93xHbjMD9PTrZdgj1XyDXxW91ms6RJw+nFVf+ayKHV0CU2Gr3pFfaXq8ae5SBEqLgGgVFU6p0nxKiiuthbLbi+AIcVZWdk7lsyOkQR429teU5oYVyn653XNjco4JHXgKPcMnW5IyCtXt28U8zL/sDWdDlmmF0hlVZl+swjODyrT8TQVkwgqGM7qbjQM419/AgVp8xZ0w+jABp9pkCEKsPC0gMFADOs6ZKVo/TrC+VV/qN8C6QWAafRFg+dvU/7KA7Yc5sJNcxoGWcZxFcgO5LAmwnRiDRpyA05YMxoNgsRMPui7tHun7S5D2kIttacJyov/sBx8Pkib/3Dn0xMek2baY5WfOqVtc4hS8kZ8wflo794fVYpEg3Z234rxKPm0O59r1bMs7FHP3NZwApZv6g1NFp7YajHiWUHMlBFToqzAeV5a8xgNuivAzBokVLz48bICml9shoOe5pw+VsOJ2XjcFgKA5EhPD/EDd2wxcM+pyU+4Bx5e/tHC2hxpgyIS2cdH2LcXHHNn9Fu6ZX2w/3wPazZ8MgKZyhfs1N74E8gEREqD9nvm783fvWNqJlvYJihMI5sIJbkhRl2121FB6YqN2vn+9iTNExYCRfDtPCU95Tb3IXbN/pj2/5f3TauV+/RAAZqy4wCPD5wPZ9GaSVtFagCj+33dEr2B4TT+ePsAJtMh+eVZviohbIg/oHRtpuJVbnLzgKKR4kDZUTjd+GjqFPU0wesqUv3cvbjeJp684blAIB+O4473p0raMH+EOEt/GEMyyFPr6RysPEMfafEW/DwhZGHDmgLqBiFrTNGUhgZJjc4RJfffkCvcyikvxNk3E+9nhX2OwVvNZ085b95lYZCSmZuvLRnN/vRlRBZosmrdmxEnVhKmQJfzaKU0tXI
 LTBRBgsy
 bnlhGVdsvC1+sZBrPWcpWURZHJg2CNozvx9Cp6XnoyZNK5rh/XHECfh1nq95xo8//0V5xv15xIzKKEUX1XQ4xrY+XBmlRllHSMu+7kJbgjVFKLfxwSqd4uUcnay9f1hfDW0GE7V8c6oOEtrLU+dvImRsmIYcgVx+SOsRjiVi4J0Y4SKr6OC6Onp5SOa+wlcJyfnK5n628ToNqMVOHgVNP+yFY+fEN7LGM/3uh5tW9a05SaSeLAvUniAOo1fT/qH62FXr98acMpjjmut+drC5QzjiwVcSOYkmd17hsfVlAl+VCi4Khg1EsWObXVWbSZntZbG6M8URPoWlnnYQKx86etmbIUAXpFf6DsWTcKw6g+Vxy4swAT8iNx4QNMNq5ZZO2b8AIq4tH52sKYHv6zVCh+d6awlTAelRMCNn83McGOdXF+vSnk75UqGm0BuDNLvi/nJ0ULtlSaD/VK+X/aAOsVWKOM1BJWpfJ+OZgfzSPZ6IqXhASoh02ff9KAleGavUNvYzK0NXBqVqni59Ko9YMCZqTiwLxo0q4jLCwpvTW66tKUw0dAk3lLQtp7WxSwwl/gNwWSXlnMRW7oq5AQ5x2vj4LC7d2C+CbLSIjiatC9tk3zyKBfiWKOyIS3xPeulu9tVJQ
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Wed, Dec 23, 2026 at 6:36=E2=80=AFAM Daejun Park via B4 Relay
<devnull+daejun7.park.samsung.com@kernel.org> wrote:
>
> From: Daejun Park <daejun7.park@samsung.com>
>
> Swap out 64 THPs from a cgroup with memory.zswap.max set to 1M. Fail if
> memory.zswap.current ends more than four THPs above the limit. One is
> for a store that starts below the limit, the others are for concurrent
> reclaimers such as kswapd.

I love more tests but I am not sure if this is a good one to have, it
seems a bit arbitrary. Zswap limit enforcing has never been super
strict, and it seems like we are setting an arbitrary acceptable range
here (four THPs). There might be a better way to do it, I didn't look
too closely.

That being said, I haven't been keeping up with zswap selftests, I
will happily leave that to Nhat :P

>
> Without "mm: zswap: check memory.zswap.max again after writeback", usage
> reaches 17.3M with 2M THPs.
>
> Signed-off-by: Daejun Park <daejun7.park@samsung.com>
> ---
>  tools/testing/selftests/cgroup/test_zswap.c | 134 ++++++++++++++++++++++=
++++++
>  1 file changed, 134 insertions(+)
>
> diff --git a/tools/testing/selftests/cgroup/test_zswap.c b/tools/testing/=
selftests/cgroup/test_zswap.c
> index 751cb2286610..b123928ae0a7 100644
> --- a/tools/testing/selftests/cgroup/test_zswap.c
> +++ b/tools/testing/selftests/cgroup/test_zswap.c
> @@ -22,6 +22,7 @@ static int page_size;
>  #define PATH_ZSWAP_ENABLED "/sys/module/zswap/parameters/enabled"
>  #define PATH_ZSWAP_SHRINKER_ENABLED "/sys/module/zswap/parameters/shrink=
er_enabled"
>  #define PATH_ZSWAP_STORED_PAGES "/sys/kernel/debug/zswap/stored_pages"
> +#define PATH_THP_PMD_SIZE "/sys/kernel/mm/transparent_hugepage/hpage_pmd=
_size"
>
>  static int read_int(const char *path, size_t *value)
>  {
> @@ -559,6 +560,138 @@ static int test_no_invasive_cgroup_shrink(const cha=
r *root)
>         return ret;
>  }
>
> +#define ZSWAP_MAX_NR_THPS 64
> +#define ZSWAP_MAX_LIMIT MB(1)
> +
> +static int zswap_max_thp_child(const char *cgroup, void *arg)
> +{
> +       size_t pmd_size =3D *(size_t *)arg;
> +       size_t size =3D pmd_size * ZSWAP_MAX_NR_THPS;
> +       s64 usage, zswpout, swapped, split, limit =3D ZSWAP_MAX_LIMIT;
> +       char buf[BUF_SIZE], *map, *mem, *p;
> +       size_t thp =3D 0;
> +
> +       map =3D mmap(NULL, size + pmd_size, PROT_READ | PROT_WRITE,
> +                  MAP_PRIVATE | MAP_ANONYMOUS, -1, 0);
> +       if (map =3D=3D MAP_FAILED)
> +               return KSFT_FAIL;
> +       mem =3D (char *)(((uintptr_t)map + pmd_size - 1) & ~(pmd_size - 1=
));
> +       if (madvise(mem, size, MADV_HUGEPAGE)) {
> +               ksft_print_msg("MADV_HUGEPAGE failed\n");
> +               return KSFT_SKIP;
> +       }
> +
> +       /* Half of each page is random, so that it takes space in zswap *=
/
> +       for (size_t off =3D 0; off < size; off +=3D page_size)
> +               for (int i =3D 0; i < page_size / 2; i +=3D 256)
> +                       if (getrandom(&mem[off + i], 256, 0) !=3D 256)
> +                               return KSFT_FAIL;
> +
> +       /*
> +        * Small pages can write back the whole excess, so all of the mem=
ory has
> +        * to be THPs. Read smaps_rollup, because memory.stat can lag beh=
ind.
> +        */
> +       if (proc_read_text(0, false, "smaps_rollup", buf, sizeof(buf)) < =
0) {
> +               ksft_print_msg("cannot read smaps_rollup\n");
> +               return KSFT_SKIP;
> +       }
> +       p =3D strstr(buf, "AnonHugePages:");
> +       if (p)
> +               thp =3D strtoul(p + strlen("AnonHugePages:"), NULL, 10) *=
 1024;
> +       if (thp < size) {
> +               ksft_print_msg("not all of the memory is in THPs\n");
> +               return KSFT_SKIP;
> +       }
> +
> +       /* Reclaim may stop early while writeback is in flight, so try ag=
ain */
> +       for (int i =3D 0; i < 10; i++)
> +               if (cg_write_numeric(cgroup, "memory.reclaim", size) !=3D=
 -EAGAIN)
> +                       break;
> +
> +       zswpout =3D get_zswpout(cgroup);
> +       if (zswpout < 0)
> +               return KSFT_FAIL;
> +       if (!zswpout) {
> +               ksft_print_msg("nothing was stored in zswap, is there fre=
e swap?\n");
> +               return KSFT_SKIP;
> +       }
> +
> +       /*
> +        * A store that starts below the limit can exceed it by one THP. =
Allow
> +        * three more for concurrent reclaimers such as kswapd.
> +        */
> +       usage =3D cg_read_s64(cgroup, "memory.zswap.current");
> +       if (usage < 0 || usage > limit + 4 * (s64)pmd_size) {
> +               ksft_print_msg("zswap usage is %" PRId64 " with a limit o=
f %" PRId64 "\n",
> +                              usage, limit);
> +               return KSFT_FAIL;
> +       }
> +
> +       /* The excess adds up over many THPs, so a few of them prove noth=
ing */
> +       swapped =3D cg_read_s64(cgroup, "memory.swap.current");
> +       if (swapped < 0)
> +               return KSFT_FAIL;
> +       if (swapped < (s64)size / 2) {
> +               ksft_print_msg("not enough memory was swapped out\n");
> +               return KSFT_SKIP;
> +       }
> +
> +       /*
> +        * The pages of even one split THP can write back the whole exces=
s,
> +        * so a pass proves nothing.
> +        */
> +       split =3D cg_read_key_s64(cgroup, "memory.stat", "thp_swpout_fall=
back");
> +       if (split < 0)
> +               return KSFT_FAIL;
> +       if (split) {
> +               ksft_print_msg("THPs were split on swapout\n");
> +               return KSFT_SKIP;
> +       }
> +       if (zswap_shrinker_enabled()) {
> +               ksft_print_msg("the zswap shrinker can hide a limit overr=
un\n");
> +               return KSFT_SKIP;
> +       }
> +       return KSFT_PASS;
> +}
> +
> +/*
> + * Check that zswap usage stays near memory.zswap.max when THPs are swap=
ped out.
> + * Each THP adds more entries than one round of writeback can remove, wh=
ich is
> + * SWAP_CLUSTER_MAX (32) per node.
> + */
> +static int test_zswap_max_thp(const char *root)
> +{
> +       int ret =3D KSFT_FAIL;
> +       char *test_group;
> +       size_t pmd_size;
> +
> +       /* Larger THPs would need gigabytes of memory and swap */
> +       if (read_int(PATH_THP_PMD_SIZE, &pmd_size) || pmd_size > MB(2) ||
> +           pmd_size / page_size <=3D 32) {
> +               ksft_print_msg("no THPs of a suitable size\n");
> +               return KSFT_SKIP;
> +       }
> +       if (cg_read_strcmp(root, "memory.zswap.writeback", "1")) {
> +               ksft_print_msg("zswap writeback is disabled\n");
> +               return KSFT_SKIP;
> +       }
> +
> +       test_group =3D cg_name(root, "zswap_max_thp_test");
> +       if (!test_group)
> +               return KSFT_FAIL;
> +       if (cg_create(test_group))
> +               goto out;
> +       /* Reclaim can start while the child fills its memory */
> +       if (cg_write_numeric(test_group, "memory.zswap.max", ZSWAP_MAX_LI=
MIT))
> +               goto out;
> +
> +       ret =3D cg_run(test_group, zswap_max_thp_child, &pmd_size);
> +out:
> +       cg_destroy(test_group);
> +       free(test_group);
> +       return ret;
> +}
> +
>  struct no_kmem_bypass_child_args {
>         size_t target_alloc_bytes;
>         size_t child_allocated;
> @@ -837,6 +970,7 @@ struct zswap_test {
>         T(test_no_kmem_bypass),
>         T(test_no_invasive_cgroup_shrink),
>         T(test_zswap_incompressible),
> +       T(test_zswap_max_thp),
>  };
>  #undef T
>
>
> --
> 2.43.0
>
>

