Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id E5889606A31A
	for <linux-mm@archiver.kernel.org>; Sat, 12 Dec 2026 16:39:17 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=F8vg92UK
Received: by kanga.kvack.org (Postfix)
	id 092A76B05B3; Sat, 12 Dec 2026 11:39:17 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 042FD6B05B4; Sat, 12 Dec 2026 11:39:16 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id EC2046B05B5; Sat, 12 Dec 2026 11:39:16 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0011.hostedemail.com [216.40.44.11])
	by kanga.kvack.org (Postfix) with ESMTP id C23206B05B3
	for <linux-mm@kvack.org>; Sat, 12 Dec 2026 11:39:16 -0500 (EST)
Received: from smtpin21.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay05.hostedemail.com (Postfix) with ESMTP id 589A340C62
	for <linux-mm@kvack.org>; Sat, 12 Dec 2026 16:39:16 +0000 (UTC)
X-FDA: 85535891112.21.5A54544
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
	by imf20.hostedemail.com (Postfix) with ESMTP id 91E051C0013
	for <linux-mm@kvack.org>; Sat, 12 Dec 2026 16:39:14 +0000 (UTC)
Authentication-Results: imf20.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=F8vg92UK;
	spf=pass (imf20.hostedemail.com: domain of sashiko-bot@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=sashiko-bot@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1797093554;
	b=gn5eaDLIqY2OP4KEMYi8Zr8FqLtUIWNA0ikIPkJI5fgJA0vvurUPCJyV2kHkJdE6Z3KNkf
	f7Be++DddMzPuRGOddL3WOYL74N5VLDk93dB3Rdg66W8WFpt0tGrlSL4QdU9V+Irfkbq+h
	sn64ULIuJP9DqKqdmLKRJNDXhDSx5KY=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1797093554;
	h=from:from:sender:reply-to:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=U2hCj3khHW9gBbgbqNtGYivFCalTKIGrEQD3imYmZwY=;
	b=Mb8wPxmkfYygkJWMqB3LJJM41kfgXwvlIDawxvJQS1snD4tuO9M/6VMz3s94WmBifN3msk
	/0ZFFxHThEgAzWtyoBDGrWYpGbxh5InsEOdk54DpdUhc0WKIPU2CB0DQYNHWtyHQ0HoYa1
	CjGMMwxAKW4IpMdw44XavY9JcodpStc=
ARC-Authentication-Results: i=1;
	imf20.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=F8vg92UK;
	spf=pass (imf20.hostedemail.com: domain of sashiko-bot@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=sashiko-bot@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id E0582438F0;
	Sat, 12 Dec 2026 16:39:13 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id AEB0E1F00936;
	Sat, 12 Dec 2026 16:39:12 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797093553;
	bh=U2hCj3khHW9gBbgbqNtGYivFCalTKIGrEQD3imYmZwY=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=F8vg92UKhbC+YbtmF9gocISTrnwWW+UnHn1KX79u5M8ZydErT6EPdxpqTC6+N3Kq9
	 BhGFTs9KAKMrYT65bcS+87Z7eQkHsfObfpr+w10BBTboY8jkALGuv4sQJBi3O8Wv8+
	 R4OUimhtYFyfgtqs/MQuVTOwDjQTcDTdefjdQJ84JEvJsY0Nl5qooCqqo6EyWWPYcr
	 lXqHU3lMRV2DMu9epBALOIJj26g88HV98tHRC8SZqv3Yp9qjWtZuCiMIbfl7DUnkcj
	 3QnKEfsmwsUEBioDgLKboPZ3kA/KODHFxeyZN2Olpck3al+g1Xmavm+FQO01lCjZtQ
	 thgjdFJ9KOpyA==
Message-ID: <sashiko-outbox-265795@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH 6/6] selftests/mm: cover mempolicy nodemask bounds
Reply-To: sashiko-reviews@lists.linux.dev
To: =?utf-8?b?R3JlZ29yeSBQcmljZSAoTWV0YSk=?= <gourry@gourry.net>, "David
 Hildenbrand" <david@kernel.org>, "Zi Yan" <ziy@nvidia.com>, "Joshua Hahn" <joshua.hahnjy@gmail.com>, "Rakie
 Kim" <rakie.kim@sk.com>, "Ying Huang" <ying.huang@linux.alibaba.com>, "Andrew
 Morton" <akpm@linux-foundation.org>, "Arnd Bergmann" <arnd@arndb.de>, "Feng
 Tang" <feng.79.tang@gmail.com>, "Michal Hocko" <mhocko@suse.com>, "Wei Xu" <weixugc@google.com>, "Aneesh
 Kumar K.V" <aneesh.kumar@linux.ibm.com>, "Ingo Molnar" <mingo@redhat.com>, "Peter
 Zijlstra" <peterz@infradead.org>, "Juri Lelli" <juri.lelli@redhat.com>, "Vincent
 Guittot" <vincent.guittot@linaro.org>, "Dietmar Eggemann" <dietmar.eggemann@arm.com>, "Steven
 Rostedt" <rostedt@goodmis.org>, "Ben Segall" <bsegall@google.com>, "Mel
 Gorman" <mgorman@suse.de>, "Valentin Schneider" <vschneid@redhat.com>, "K
 Prateek Nayak" <kprateek.nayak@amd.com>, "Baolin Wang" <baolin.wang@linux.alibaba.com>, "Liam
 R. Howlett" <liam@infradead.org>, "Vlastimil Babka" <vbabka@kernel.org>, "Mike
 Rapoport" <rppt@kernel.org>, "Shuah Khan" <shuah@kernel.org>
Cc: linux-mm@kvack.org
In-Reply-To: <20261211-mempolicy-fixes-v1-6-25d5529aa0d6@gourry.net>
References: <20261211-mempolicy-fixes-v1-0-25d5529aa0d6@gourry.net>
 <20261211-mempolicy-fixes-v1-6-25d5529aa0d6@gourry.net>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Sat, 12 Dec 2026 16:39:12 +0000
X-Rspam-User:
X-Rspamd-Server: rspam06
X-Rspamd-Queue-Id: 91E051C0013
X-Stat-Signature: nzh8q6zu3qfncffgqiiu5dr64odz49yy
X-Spam-Status: No, score=-11.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-HE-Tag: 1797093554-319257
X-HE-Meta: U2FsdGVkX1/GcxRAxBCn7F8AlnpSeSHEFWVmu5Z4oMA6j7+9dx5UX2HlZdukkPDG6pWvgp/F48jDVB7JwcyIJKB5OvCLAmjCfqOMSRwbp4lWVROO1TxVzCYexDE8gUhrd4zS1MRQskKHLt0nekVP2tDXdJOY45g39y2sCm0KlK3CmGDXgMQGK1VR4Qln6ugyWQ6dT+EcYh8YPdKfYqsUz/+hPMzQfD3FpowWaSmGZ1RXEIoqjCdLqPqhU3SsxwkQ0lr2y07Z57JhjgeAasTThn2eqY2hZKSxdAq7CYyNF3BFkdivSlp5D/6wmWxwy3C/Nlul1U5OPutYgnvLYFFEVl+K5VTdMtPkkHlUv4TeFvuQG3fBGt5t1dbMBBHe4JCkYcD8wlaoCUJ2rfivv+NMajnkDQgaggk/K2kCVPo4Jgyt2BL08FyIgVQYtWWPkXWMO/CIhcoflkKHKe/y+ln+wFmjoN2mLcAa7ejcFtCV6q8orMrwZG9rN9D2dr3HhTv8WXa3+tN2YLSinSuOCB8VefDvwHCvIXLcNkdbP34rKL9jtqZhmAUJLNuU4t+PFpRfYKH91UgEwngvEYbo2z09mnHBUEDbF5bvb+vqMnUqIlr05HunQ6d5KJ2l+R3ptUo1xZhsly+NvN5uK7AASnftWyo7nNnmxjcAuRVDd0Dwm9HaS09gUZpFPev+RhlRNVsFB4JpaR2F3xoyvzsgCizrn9rnL8M3bjmN9MreYKp9avfU73/v1kYBqip8jTjiqGvZbkkO6r12NN+78dtB3e98S60KI/VOmqBOrTtgaO3EqaZIV3S7OLWo0CCs0IpLAbOf5TsCNRZgJSCfg96RhGLpF1LWaluatTfNct9etoOC/tVINqh0OfEat39taeLFqmYX3E+KlizFcSffiWP3QvTkImzUlhwLqwH6t/dp88AyCX0b4/TsFk4MwO1B/gkip6G6AC3n5uJZTSF4YJAEqkM
 m0/ITm+P
 0Msfxf1fvpRNa9yUxEdu0R7xBeMwOHH4kwyOAfdbRaY+pA3JYCV0gedaZaJeGz4iXORN3d/ob5W1vsfXfePf5A1H3770heqq9+hr0vkpEA8QZHMwlHERfOkGY7OxRbdyOEfn9p9Kbb7MlOLDz+xB0VWHo7FOeubCG++UmnGs5OftK25fqQIm/7p3WA97gLazDgNNueqchwWLaInbRrBh5v9F3vHFP1LQxBMce8FE4K2I3X7ebcx/H0GX/22POGpPDWV64ZaYX84hHlmcRBAxV0HAdlndgTLklgbKpoRbuvQc9duEtSzRhZvxNO2OW1hui0zEXLMEK2bHBA3lSdoeKNCaFRkfDwkizHaLixCWAJLt0OQhm8EzW/lLFHqblEs91WvomsE0qzVJbFiP3bGVgX17NinEZKbneaid+3DbekUXHKWkFIGhTVLh088q+HSpaJe2M32hue/Xt97rBArygHQDH0ksfIsuEUQ5LGKGU7YRFvmzMMqsd0aOI97k/igSfIJk25nkRN4NjQl9vlkGUuBVNY1O7P8qIH2us6JbLTwxyuKp1WDUc2Hdq6WTeIHaA42lqBV1rB6ncCidmjU/Q52ljeUjp4Nr++/D9HYkWp2E1DKtzjjvlha8qroFlQtvuT63irgmOcEVyAEsoCx0zUEM1U1gke7ghaFjkYE6ijKv0bndEkAMeeRKAqBmSCDSUj1oFUadqYj2e8XXj6QN012FHoDUJOybeUC0Q4r1sAL7713j2jxGt58kcg2eitKF3CfcFlS3c2SnleudcpSEVp36P3KRFJWpIFjkY0dhDtw/tlKa6/rDjU19mFjUbEaqhdltfNvHNWUPCRTC3prZ9aFi7wNqYBr4kHSmfYsm1qH1HZoQM4huV9kWsONX2HrAWNyjKc/nlx5WIrciCXTBJHNA0J4hhCeChHx1pY5eMrmes8jpJMefm7siCOqi204HOgpk9
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Thank you for your contribution! Sashiko AI review found 3 potential
issues to consider:
- [Medium] selftests/mm: mempolicy input_padding() scales quadratically
  and times out
- [Medium] selftests/mm: run_vmtests.sh fails mempolicy_32 without IA32
  emulation
- [Low] selftests/mm: mempolicy_32 rule omits CPPFLAGS, LDFLAGS, and
  LOCAL_HDRS
--

commit 4907b837bb396490638afc8383577bc39a4b6ed1
Author: Gregory Price (Meta) <gourry@gourry.net>

selftests/mm: cover mempolicy nodemask bounds

This commit adds a new mempolicy selftest covering variable-sized nodemask
bounds for set_mempolicy() and get_mempolicy(), along with a 32-bit
multilib build on x86_64 wired into run_vmtests.sh.

> diff --git a/tools/testing/selftests/mm/Makefile b/tools/testing/selftest=
s/mm/Makefile
> index 675ec57d47dec..4617fd8080760 100644
> --- a/tools/testing/selftests/mm/Makefile
> +++ b/tools/testing/selftests/mm/Makefile

[ ... ]

> @@ -201,6 +203,11 @@ $(OUTPUT)/uffd-wp-mremap: uffd-common.c
>  $(OUTPUT)/protection_keys: pkey_util.c
>  $(OUTPUT)/pkey_sighandler_tests: pkey_util.c
> =20
> +$(OUTPUT)/mempolicy_32: CFLAGS +=3D -m32
> +$(OUTPUT)/mempolicy_32: mempolicy.c
> +	$(call msg,CC,,$@)
> +	$(Q)$(CC) $(CFLAGS) $^ $(LDLIBS) -o $@
> +

[Severity: Low]
Should this rule depend on $(LOCAL_HDRS) and use $(LINK.c) like the
standard rule in tools/testing/selftests/lib.mk?

Invoking $(CC) $(CFLAGS) directly drops $(CPPFLAGS) and $(LDFLAGS)
(including $(USERLDFLAGS), such as make USERLDFLAGS=3D-static), and omitting
$(LOCAL_HDRS) means incremental builds will not rebuild mempolicy_32 when
kselftest_harness.h or kselftest.h changes.

> diff --git a/tools/testing/selftests/mm/mempolicy.c b/tools/testing/selft=
ests/mm/mempolicy.c
> new file mode 100644
> index 0000000000000..acf8ab090707d
> --- /dev/null
> +++ b/tools/testing/selftests/mm/mempolicy.c

[ ... ]

> +TEST_F(mempolicy, input_padding)
> +{
> +	unsigned long bits, limit =3D self->page_size * CHAR_BIT;
> +
> +	/* The input ABI uses maxnode - 1 significant bits. */
> +	for (bits =3D 1; bits < limit; bits++) {
> +		self->mask[bits / BITS_PER_LONG] =3D
> +			1UL << (bits % BITS_PER_LONG);
> +		ASSERT_EQ(0, syscall(SYS_set_mempolicy, MPOL_LOCAL,
> +				     self->mask, bits + 1)) {
> +			TH_LOG("padding at bit %lu was not ignored", bits);
> +		}
> +		self->mask[bits / BITS_PER_LONG] =3D 0;
> +	}
> +}
> +
> +TEST_F(mempolicy, input_significant_bits)
> +{
> +	unsigned long bit, bits, limit =3D self->page_size * CHAR_BIT;
> +
> +	/* MPOL_LOCAL rejects every nonempty mask, supported nodes or not. */
> +	for (bit =3D 0; bit < limit - 64; bit++) {
> +		bits =3D (bit / 64 + 1) * 64 + 1;
> +		self->mask[bit / BITS_PER_LONG] =3D
> +			1UL << (bit % BITS_PER_LONG);
> +		errno =3D 0;
> +		ASSERT_EQ(-1, syscall(SYS_set_mempolicy, MPOL_LOCAL,
> +				      self->mask, bits + 1)) {
> +			TH_LOG("significant bit %lu was ignored", bit);
> +		}
> +		ASSERT_EQ(EINVAL, errno);
> +		self->mask[bit / BITS_PER_LONG] =3D 0;
> +	}
> +}

[Severity: Medium]
Will input_padding() exceed the 30-second TEST_TIMEOUT_DEFAULT in
kselftest_harness.h on 64KB-page kernels?

In mm/mempolicy.c:get_nodes(), while (maxnode > MAX_NUMNODES) walks
backwards one word at a time via get_bitmap().  Because all lower bits are
zero, every iteration scans down to MAX_NUMNODES, and each successful
MPOL_LOCAL call allocates and RCU-frees a struct mempolicy via mpol_new().

On a 64KB-page kernel (limit =3D 524,288), that is over 2 billion
copy_from_user() calls across 524,287 syscalls, so the harness kills the
test with SIGKILL and fails run_vmtests.sh.  input_significant_bits()
similarly sweeps every bit up to limit - 64.

Sampling bit offsets around word and compat-word boundaries, power-of-two
node limits, and the page-end limit would keep the ABI coverage without
scaling quadratically in PAGE_SIZE.

> diff --git a/tools/testing/selftests/mm/run_vmtests.sh b/tools/testing/se=
lftests/mm/run_vmtests.sh
> index 973cb715b3266..3e554bf806bd5 100755
> --- a/tools/testing/selftests/mm/run_vmtests.sh
> +++ b/tools/testing/selftests/mm/run_vmtests.sh
> @@ -453,6 +453,10 @@ CATEGORY=3D"thp" run_test ./transhuge-stress -d 20
>  CATEGORY=3D"thp" run_test ./folio_split_race_test
> =20
>  CATEGORY=3D"migration" run_test ./migration
> +CATEGORY=3D"migration" run_test ./mempolicy
> +if [ -x ./mempolicy_32 ]; then
> +	CATEGORY=3D"migration" run_test ./mempolicy_32
> +fi

[Severity: Medium]
Can this fail run_vmtests.sh on x86_64 kernels without IA32 emulation?

mempolicy_32 is built whenever the host toolchain supports -m32, so
[ -x ./mempolicy_32 ] succeeds even when the target kernel disables IA32
emulation (CONFIG_IA32_EMULATION=3Dn or ia32_emulation=3D0).  execve() then
fails with ENOEXEC (exit 126), which run_test() reports as a failure.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261211-mempolicy-=
fixes-v1-0-25d5529aa0d6@gourry.net?part=3D6

