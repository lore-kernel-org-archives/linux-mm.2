Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 76783606A322
	for <linux-mm@archiver.kernel.org>; Sat,  5 Dec 2026 11:27:33 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=b4OiYrbu
Received: by kanga.kvack.org (Postfix)
	id 385D66B00EF; Sat,  5 Dec 2026 06:27:32 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 336896B05B1; Sat,  5 Dec 2026 06:27:32 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 24CAF6B05B2; Sat,  5 Dec 2026 06:27:32 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0015.hostedemail.com [216.40.44.15])
	by kanga.kvack.org (Postfix) with ESMTP id F02606B00EF
	for <linux-mm@kvack.org>; Sat,  5 Dec 2026 06:27:31 -0500 (EST)
Received: from smtpin09.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay02.hostedemail.com (Postfix) with ESMTP id 7C8C31203C7
	for <linux-mm@kvack.org>; Sat,  5 Dec 2026 11:27:31 +0000 (UTC)
X-FDA: 85509703902.09.E404B33
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
	by imf06.hostedemail.com (Postfix) with ESMTP id E43BC180009
	for <linux-mm@kvack.org>; Sat,  5 Dec 2026 11:27:29 +0000 (UTC)
Authentication-Results: imf06.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=b4OiYrbu;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf06.hostedemail.com: domain of alx+linux-hardening@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=alx+linux-hardening@kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796470050;
	b=fr/TBlQFhlAh87zoAEostms0S7EVvAWjcx8BgPmCrn1n5a3qFeVzLM60qxbay6rZ7vXecD
	5OriR954AQwVSXt4ieCp/sMpJJqDrCWQW04pAIL5zcRGdrtt1G2uwOFQumDlC4g5KLixn5
	jOc6XomsBDKcA4VQIIXguJTKvXWDMyU=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796470050;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=kS9Xj9H0yi9oGWTb83d/+yoroSkcD2L+iw0eXYmDZNo=;
	b=XUb8bvrhTkHlhAGtfr3FDEqmI8FWVwUc760SN9vTFLMD7gAH/pUGA8oLW364Fn9R3D9P4i
	r3WFbtWF/ctJScjTJurkNWggNyWvelmWEZeLTywKx/VHgl+Yu6Q4VGCPLa4pQ7iGcgRhfd
	lOu1lJMdYKZ6CJXkV5hZVSLK4vrYh0A=
ARC-Authentication-Results: i=1;
	imf06.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=b4OiYrbu;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf06.hostedemail.com: domain of alx+linux-hardening@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=alx+linux-hardening@kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id 2F1CF605E7;
	Sat,  5 Dec 2026 11:27:29 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 029AA1F0092B;
	Sat,  5 Dec 2026 11:27:23 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796470048;
	bh=kS9Xj9H0yi9oGWTb83d/+yoroSkcD2L+iw0eXYmDZNo=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=b4OiYrbudFYTt+2SPVebtrVN7HliTO6JoC27EvGGap5CNw3P0Zs+GFXokF52jxuRj
	 7GFfBmD416JKXYMp/jtgRgXp3XQARU4IdXTCbIN45sTM6begwhX26dhu+8FyyKLRzL
	 CoOAEEUpwLmZ3V6YnJroTb+Pb/gLDjMwHeNhubcd9E4KpiPDil/MEuucUjdNIQK3qt
	 hNp+hqrU0iQBdnqujltDOUpYzsCATKwtBcRcL1xZV/31ulrOsI4KneywQ1UCK0qL/u
	 34Zb3iXVW/I6goPh61FTZMFE38vhQCAJyS2lbEQ1G7eXQwbFEUzgJ5bRB3IhZ8IBec
	 S5Qi5mroTmMNA==
Date: Sat, 5 Dec 2026 12:27:21 +0100
From: Alejandro Colomar <alx+linux-hardening@kernel.org>
To: Hang Zhengyang <hang.zhengyang1010@gmail.com>
Cc: Andrew Morton <akpm@linux-foundation.org>, Kees Cook <kees@kernel.org>, 
	Lorenzo Stoakes <ljs@kernel.org>, Chris Mason <mason@kernel.org>, 
	Catalin Marinas <catalin.marinas@arm.com>, Joey Gouly <joey.gouly@arm.com>, 
	Christian Brauner <brauner@kernel.org>, Alexander Viro <viro@zeniv.linux.org.uk>, 
	Jan Kara <jack@suse.cz>, David Hildenbrand <david@kernel.org>, 
	"Liam R. Howlett" <liam@infradead.org>, Vlastimil Babka <vbabka@kernel.org>, 
	Mike Rapoport <rppt@kernel.org>, Michal Hocko <mhocko@suse.com>, 
	Suren Baghdasaryan <surenb@google.com>, Shuah Khan <shuah@kernel.org>, Gregory Price <gourry@gourry.net>, 
	Jann Horn <jannh@google.com>, Pedro Falcato <pfalcato@suse.de>, 
	Florent Revest <revest@chromium.org>, linux-mm@kvack.org, linux-fsdevel@vger.kernel.org, 
	linux-kselftest@vger.kernel.org, linux-hardening@vger.kernel.org, linux-api@vger.kernel.org, 
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH 2/2] selftests/mm: test exec of a PT_GNU_STACK PF_X
 program under MDWE
Message-ID: <axPydJlTl_J6f7qS@devuan>
References: <20261205105547.1251214-1-hang.zhengyang1010@gmail.com>
 <20261205105547.1251214-3-hang.zhengyang1010@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: multipart/signed; micalg=pgp-sha512;
	protocol="application/pgp-signature"; boundary="jpuq5u37aeqguatp"
Content-Disposition: inline
In-Reply-To: <20261205105547.1251214-3-hang.zhengyang1010@gmail.com>
X-Stat-Signature: jg8hnptgm468tog4rpxpudbpbojxzsjs
X-Spam-Status: No, score=-16.1 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-Rspam-User:
X-Rspamd-Queue-Id: E43BC180009
X-Rspamd-Server: rspam07
X-HE-Tag: 1796470049-228083
X-HE-Meta: U2FsdGVkX19FqVxW5+moEjC1pBlN2FM/TR/AGn0q0hW3TNLdp5QQfMqxXF4jnL4O4V56rjo4VqP3MEdIA+fpSJMq/csSwfMefdQtHacye9U28I5OT1lPWiCvP4N2jSP6Ipq4t0JNquYj6UdM4s3bwc+FstHnQ1gPG9z1CF4WmIWdKq/D/hXhYTJz4wz/NbLTDXIrX//n2FasLcFMZ8WVqLAWmDtDm2MftAycdkWFf3oDqga87Vr2axwosPqxbOXXLrF0QU7kpMiIh7pe0LpektT3eaoiXb+QvQfsYQ5o3vj73Sz0rG2MT4SpO02AMTwGQ08HQMDG7Z/jpsrYcbttNW4GK0WoyGeLGej/CgGL75Lx0E0XCbA1rjd3noBWzsgu4+wxMg/lk/ysfpBTRiZRokGqapVMxpZ8oxiH2SdhPfWoomTgyz1IgAERqEVdiRvwwu9QjQAmaMFjY7gGDmyXxMxaeVWsjBu6loRKY4AcVxZHi3787o5radus0vAmOo3a7ma8ub3qnYxty1Nt9xDPcJJMD6TFf7Lt8WWTS7MiAn0qSh0hb1ENCFZpK1EPqImqUFtcJzPZfPS4bfMm6xpTRRjfM51MGCVRbYx0T3Uhm00xX9tZpJG8PTuMi65qQHRzoFNMy+RDZo8Hx/6rs+mb18kzaG6C3cgFteOjGW5b1hSBBSMYj4DAtfQMlZntoY/FXsgsTihAWh2eaq+akRxQB5r6mpwft1KT87yIzKvLOIgtHY/kSF+aL/f+MvSJs+HfjYYnDCre6UDGjQhhf+wpnis6iv39kJiTLM4GS2XNJMgks5w12HetMafuRExrENoVujprG11o/XiI+l4s2o0UADcguzXHebwiSWRxk33kZYcJHzEE1pAEg64u5mJyFJTft69+/nEj0MzNJ6f5WgymMXy7sZlqpNdM6OtM3x6gxFKFyC+p9a0YBbRiv21KU6gCDrvx3gN8EJ728t5Kig/
 qVUUGl+K
 A/5bKyGp8l5ad4JACPgTTpVd1vDh0EFCWjblxpCW8Ae5LgB/B2piTIDOlqMCGIS3lylzhYS3VkKkTqgK386s5Sn16HypeUUQkSQ43I7owHQOy1MBrxLXLs347LcfbMllCL5mGwXibgtmjXzFikFDZ/gXpno+Lb5zk0GvYTeMOEONn7bSkCk1nCDRTHWhVSAKZtP9MYV8+sTqb8hCH9mTFBUEP1Q1ySGEhMoJfjZRt30oTdLCf0pVfZSCfoR2LjNUukiHSbIh8edYm09AzHCEOn/K2f5FqQ8VvVzYKTZfxle6vGmBXUSKxcbyFHgC8x9o38I5Tsjm1l7YjqJXRMbOQR5dyjsWxC37cg3gdFSLSNNLtzS7Gr+EA1bGihRKWug0ndjt9aF+4NLlr4q1FLBVbfohcytK1GLuPThN80ZOErnd7Z2L/OpVDw3/uDUPqIsoWRikaF4PfsxKDc6Yq0MgwIdDIphc8CtMfZuHVVZL8MC7+WWKs73IAbdIG7ZbL5vRca68PXFGqHEuG4q3ZC9ewHmCRaWr8rq7DuWjlkjoo9ENxTkyWsU6XX9ad3EoFYbJx6SJh2D8nW0GyLrUr8bmJT0aPCtfvodhhArHLxqlyw5ycnl4yh9DBqbrgfzG/CAiVEP/QhzPAEeWNJwQp9LIDbNn0oaVS9rHt7EJ5r7zCn+zhGgDewh0CZqn5pwKveJE3oRZymQq44CsvpLZEMQzA4Hf72D33lfsRJJGbWi9+BM09PdAYdVUm5gB4n+8HYZtRavMGkUAW7S/jc2bOFtlbDaYopua9g+9duegQE/hV2VZ9pIgtiCzB/4BgYWiDnTUfTz4jXBGh7LS2cJuSrbxA/U1cRo2pfey87Nvq
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1


--jpuq5u37aeqguatp
Content-Type: text/plain; protected-headers=v1; charset=utf-8
Content-Disposition: inline
Content-Transfer-Encoding: quoted-printable
From: Alejandro Colomar <alx+linux-hardening@kernel.org>
To: Hang Zhengyang <hang.zhengyang1010@gmail.com>
Cc: Andrew Morton <akpm@linux-foundation.org>, Kees Cook <kees@kernel.org>, 
	Lorenzo Stoakes <ljs@kernel.org>, Chris Mason <mason@kernel.org>, 
	Catalin Marinas <catalin.marinas@arm.com>, Joey Gouly <joey.gouly@arm.com>, 
	Christian Brauner <brauner@kernel.org>, Alexander Viro <viro@zeniv.linux.org.uk>, 
	Jan Kara <jack@suse.cz>, David Hildenbrand <david@kernel.org>, 
	"Liam R. Howlett" <liam@infradead.org>, Vlastimil Babka <vbabka@kernel.org>, 
	Mike Rapoport <rppt@kernel.org>, Michal Hocko <mhocko@suse.com>, 
	Suren Baghdasaryan <surenb@google.com>, Shuah Khan <shuah@kernel.org>, Gregory Price <gourry@gourry.net>, 
	Jann Horn <jannh@google.com>, Pedro Falcato <pfalcato@suse.de>, 
	Florent Revest <revest@chromium.org>, linux-mm@kvack.org, linux-fsdevel@vger.kernel.org, 
	linux-kselftest@vger.kernel.org, linux-hardening@vger.kernel.org, linux-api@vger.kernel.org, 
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH 2/2] selftests/mm: test exec of a PT_GNU_STACK PF_X
 program under MDWE
Message-ID: <axPydJlTl_J6f7qS@devuan>
References: <20261205105547.1251214-1-hang.zhengyang1010@gmail.com>
 <20261205105547.1251214-3-hang.zhengyang1010@gmail.com>
MIME-Version: 1.0
In-Reply-To: <20261205105547.1251214-3-hang.zhengyang1010@gmail.com>

Hi Hang,

> Date: 2026-12-05 10:55:47+0000
> From: Hang Zhengyang <hang.zhengyang1010@gmail.com>
>
> Add mdwe_execstack, a helper linked with -z execstack. It exits 1 if
> its stack is writable and executable, and 0 if not. Add an exec_stack
> test that runs it in each mdwe variant. Where MDWE is inherited across
> exec ("enabled" and "inherited"), the stack must not be writable and
> executable. In the other variants it must be, as the marking asks.
>=20
> The helper checks that its own PT_GNU_STACK has PF_X, and the test is
> skipped if not. So a build that loses -z execstack can't pass the test.
>=20
> Signed-off-by: Hang Zhengyang <hang.zhengyang1010@gmail.com>
> ---
>  tools/testing/selftests/mm/Makefile         |  3 ++
>  tools/testing/selftests/mm/mdwe_execstack.c | 44 +++++++++++++++++++++
>  tools/testing/selftests/mm/mdwe_test.c      | 43 ++++++++++++++++++++
>  3 files changed, 90 insertions(+)
>  create mode 100644 tools/testing/selftests/mm/mdwe_execstack.c
>=20
> diff --git a/tools/testing/selftests/mm/Makefile b/tools/testing/selftest=
s/mm/Makefile
> index 675ec57d47de..5e0de1666e2f 100644
> --- a/tools/testing/selftests/mm/Makefile
> +++ b/tools/testing/selftests/mm/Makefile
> @@ -98,6 +98,7 @@ TEST_GEN_FILES +=3D split_huge_page_test
>  TEST_GEN_FILES +=3D ksm_tests
>  TEST_GEN_FILES +=3D ksm_functional_tests
>  TEST_GEN_FILES +=3D mdwe_test
> +TEST_GEN_FILES +=3D mdwe_execstack
>  TEST_GEN_FILES +=3D hugetlb_fault_after_madv
>  TEST_GEN_FILES +=3D hugetlb_madv_vs_map
>  TEST_GEN_FILES +=3D hugetlb_dio
> @@ -267,6 +268,8 @@ $(OUTPUT)/migration: LDLIBS +=3D -lnuma
> =20
>  $(OUTPUT)/rmap: LDLIBS +=3D -lnuma
> =20
> +$(OUTPUT)/mdwe_execstack: LDFLAGS +=3D -z execstack
> +
>  local_config.mk local_config.h_gen: check_config.sh
>  	@{ $(patsubst @%,%,$(call msg,CHK,config,$@)) :; } >&2
>  	$(Q)CC=3D"$(CC)" CFLAGS=3D"$(CFLAGS)" ./check_config.sh
> diff --git a/tools/testing/selftests/mm/mdwe_execstack.c b/tools/testing/=
selftests/mm/mdwe_execstack.c
> new file mode 100644
> index 000000000000..820d8821d650
> --- /dev/null
> +++ b/tools/testing/selftests/mm/mdwe_execstack.c
> @@ -0,0 +1,44 @@
> +// SPDX-License-Identifier: GPL-2.0
> +/*
> + * Helper for mdwe_test, linked with -z execstack so that its PT_GNU_STA=
CK
> + * asks for an executable stack. Exits 1 if its stack is writable and
> + * executable, 0 if not, 2 if it can't tell, and 4 (KSFT_SKIP) if it was=
n't
> + * linked with -z execstack after all.
> + */
> +#include <link.h>
> +#include <stdio.h>
> +#include <string.h>
> +#include <sys/auxv.h>
> +
> +static int asks_for_exec_stack(void)
> +{
> +	const ElfW(Phdr) *phdr =3D (const void *)getauxval(AT_PHDR);
> +	unsigned long i, n =3D getauxval(AT_PHNUM);
> +
> +	for (i =3D 0; phdr && i < n; i++)
> +		if (phdr[i].p_type =3D=3D PT_GNU_STACK)
> +			return !!(phdr[i].p_flags & PF_X);
> +	return 0;
> +}
> +
> +int main(void)
> +{
> +	char line[256], perms[5];
> +	FILE *f;
> +
> +	if (!asks_for_exec_stack())
> +		return 4;
> +	f =3D fopen("/proc/self/maps", "r");
> +	if (!f)
> +		return 2;
> +	while (fgets(line, sizeof(line), f)) {

Lines returned by fgets(3) should almost always be verified.  If you end
up with a truncated line, you might end up in a weird situation.  This
should do it:

		if (!strchr(line, '\n'))
			return 2;

> +		if (!strstr(line, "[stack]"))
> +			continue;
> +		fclose(f);
> +		if (sscanf(line, "%*s %4s", perms) !=3D 1)
> +			return 2;

sscanf(3) is rather complex, and easy to misuse.  How about using simple
string functions?:

		const char  *p;

		p =3D strpbrk(line, " \t");
		if (p =3D=3D NULL)
			return 2;
		p +=3D strspn(line, " \t");

This should also result in faster tests, since sscanf(3) is slower than
<string.h> functions.

> +		return perms[1] =3D=3D 'w' && perms[2] =3D=3D 'x';

And how about this to avoid manual byte operations?:

		return strstr(p, "wx") =3D=3D p+1;


Have a lovely day!
Alex

> +	}
> +	fclose(f);
> +	return 2;
> +}
> diff --git a/tools/testing/selftests/mm/mdwe_test.c b/tools/testing/selft=
ests/mm/mdwe_test.c
> index 647779653da0..3d79d370d702 100644
> --- a/tools/testing/selftests/mm/mdwe_test.c
> +++ b/tools/testing/selftests/mm/mdwe_test.c
> @@ -7,8 +7,10 @@
>  #include <linux/mman.h>
>  #include <linux/prctl.h>
> =20
> +#include <limits.h>
>  #include <stdio.h>
>  #include <stdlib.h>
> +#include <string.h>
>  #include <sys/auxv.h>
>  #include <sys/prctl.h>
>  #include <sys/wait.h>
> @@ -284,6 +286,47 @@ TEST_F(mdwe, mmap_FIXED)
>  	EXPECT_EQ(p, self->p);
>  }
> =20
> +TEST_F(mdwe, exec_stack)
> +{
> +	/* Without MDWE after exec, the marking gives a writable executable sta=
ck */
> +	int expect_wx =3D !(variant->enabled && variant->inherit);
> +	char helper[PATH_MAX], *slash;
> +	ssize_t len;
> +	pid_t pid;
> +	int status;
> +
> +	len =3D readlink("/proc/self/exe", helper, sizeof(helper) - sizeof("mdw=
e_execstack"));
> +	if (len <=3D 0)
> +		SKIP(return, "can't read /proc/self/exe");
> +	helper[len] =3D '\0';
> +	slash =3D strrchr(helper, '/');
> +	ASSERT_NE(slash, NULL);
> +	strcpy(slash + 1, "mdwe_execstack");
> +	if (access(helper, X_OK))
> +		SKIP(return, "mdwe_execstack not found");
> +
> +	pid =3D fork();
> +	ASSERT_GE(pid, 0);
> +	if (pid =3D=3D 0) {
> +		execl(helper, helper, (char *)NULL);
> +		perror("execl mdwe_execstack");
> +		_exit(126);
> +	}
> +	ASSERT_EQ(waitpid(pid, &status, 0), pid);
> +	ASSERT_TRUE(WIFEXITED(status)) {
> +		TH_LOG("mdwe_execstack killed by signal %d", WTERMSIG(status));
> +	}
> +	if (WEXITSTATUS(status) =3D=3D KSFT_SKIP)
> +		SKIP(return, "mdwe_execstack wasn't linked with -z execstack");
> +	ASSERT_LT(WEXITSTATUS(status), 2) {
> +		TH_LOG("mdwe_execstack failed with %d", WEXITSTATUS(status));
> +	}
> +	EXPECT_EQ(WEXITSTATUS(status), expect_wx) {
> +		TH_LOG("the stack is %swritable and executable after exec",
> +		       WEXITSTATUS(status) ? "" : "not ");
> +	}
> +}
> +
>  TEST_F(mdwe, arm64_BTI)
>  {
>  	int ret;
> --=20
> 2.53.0
>=20
>=20

--=20
<https://www.alejandro-colomar.es>

--jpuq5u37aeqguatp
Content-Type: application/pgp-signature; name="signature.asc"

-----BEGIN PGP SIGNATURE-----

iQIzBAABCgAdFiEES7Jt9u9GbmlWADAi64mZXMKQwqkFAmsT9RMACgkQ64mZXMKQ
wqnbLBAAhv5LDEApWNiU0l2swrr7F/cteU6+MB5SST3OtqzXCX+H1hjH+LYXCPfp
EiCaqTWyjsIYgAo6nqIPPhgvDBEibvFRg2xTSmObbYf5RSH+LpwtBrETk/c9Woid
mb7gBseW7yLUKAkI8K6K9Lnj4CElwgsi63BG6S0ZAPZatAJrAzx/XPXTCvjwPtxP
Jpdp/+sjdq2gFNlwBho65u8hdJeppDmr/87NhrGjrWz+pTuR2c2i8c5cfYvTf77M
WNMYJ3b7DObHp9pnqldPf0sHo1qKDIAtHDgZjaSZrwrdrtvlGxLswDdPnkg6sFlK
D9T35R6BpUkS5cVpwgJze3yzQt65pmCm/V+Onamic0vGcbPjoLTJGYaaG1oGF5U8
0/B3IEnKO7oouYygDK2QV9CHoFeYyVAUrtDz0ZFheDtrFcjDILyZNxw35u3OZrfU
AMunGCl9S7E9Br2fq/yVYT8tUfU2wUXT7QdegaZi1AKyKOS5qP54cyUn/5mwHEic
q6RfaHSoJEk2h5LNJneqmiA6OHZWaUMVvCiYERmoTm0t8WVbGdvAull3pOofZw6V
L+QsxWCXjmwPPqBh6Skyw7fdFIi2K1RaafYUI98uZYc7x0Uouws+USU9jBRLdniN
PpmW+7M6pMQWex1XNxFPmxx+gLYRp6HCDnCBv5c29vXfAYGHyQk=
=OyJw
-----END PGP SIGNATURE-----

--jpuq5u37aeqguatp--

