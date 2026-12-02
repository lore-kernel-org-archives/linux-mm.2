Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id B9DAB606A322
	for <linux-mm@archiver.kernel.org>; Wed,  2 Dec 2026 02:53:23 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=JA/2MOfn
Received: by kanga.kvack.org (Postfix)
	id 87A046B00EF; Tue,  1 Dec 2026 21:53:22 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 851A86B062C; Tue,  1 Dec 2026 21:53:22 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 767696B05E8; Tue,  1 Dec 2026 21:53:22 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0016.hostedemail.com [216.40.44.16])
	by kanga.kvack.org (Postfix) with ESMTP id 0F6BB6B062C
	for <linux-mm@kvack.org>; Tue,  1 Dec 2026 21:53:22 -0500 (EST)
Received: from smtpin03.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay06.hostedemail.com (Postfix) with ESMTP id 9734EA70BA
	for <linux-mm@kvack.org>; Wed,  2 Dec 2026 02:53:21 +0000 (UTC)
X-FDA: 85497521802.03.F969861
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
	by imf28.hostedemail.com (Postfix) with ESMTP id 06D7BC0010
	for <linux-mm@kvack.org>; Wed,  2 Dec 2026 02:53:19 +0000 (UTC)
Authentication-Results: imf28.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b="JA/2MOfn";
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf28.hostedemail.com: domain of sashiko-bot@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=sashiko-bot@kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796180000;
	b=j4pWVDVRiXd1wJJk+aGGyUgaFoz95R7ZNsia3IBrbWypn8nr7Rf4yoytLp1z0g1X4Glhth
	xcB/2al8bSWRLOU2UnjGACZw/73tNKHP/bPzMjatzoiEXz4HTd+dJ/HvZ1tuHJV5k1Yw5W
	wFOIwEIOZjpad3jxFEyp4IKVd/dpO6A=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796180000;
	h=from:from:sender:reply-to:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:  content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=T3RdDELmj3dHIv1GotMlOf9EDV5GFRy5zD5wuWQAj3w=;
	b=loIs3xfYmfVWSTErxq+XYOeRBKq6EUqo2xmzHu7vQMs0Nntr2/ErLEwxlJYpZ3aZCBljMK
	WmCpkZvMSSni6nXHxn0v4rK9b+S8YyoYCtu0wSg6tu08dWWTV+3Fpq3Q4QEMCA3INpBgwD
	W4GPveruhF6dv/ebaV+18xBWQG1nfJk=
ARC-Authentication-Results: i=1;
	imf28.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b="JA/2MOfn";
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf28.hostedemail.com: domain of sashiko-bot@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=sashiko-bot@kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id 7424D60DE5;
	Wed,  2 Dec 2026 02:53:19 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 56C081F000C1;
	Wed,  2 Dec 2026 02:53:17 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796179999;
	bh=T3RdDELmj3dHIv1GotMlOf9EDV5GFRy5zD5wuWQAj3w=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=JA/2MOfnOqdRy+1Xh0P7WsjCR+Q/Z49Hg7Tlg7YyehSgItZ9WKEwmZo/Sw/fVcQOr
	 KzqbjyzLqL5bUwxtT+Ft4r0tjqVA10njRFci801mIjh0sRCeya2MJKGqdJ3k4IqMfu
	 O/bsG/STxmdLrM1vB2mVpycyayKB+NKWI8lf8yjOyNPrx7iB8EoaLe7yWaYDn5kaUK
	 kLhAFVXAarzmRiq+j/sA+QSvNUa6zuoKZkBbesOeNQK2VspMf4GRkrjz3vtb0/8XcH
	 F9YA6bt+qzLNSM5GK4onS66x01ahdx6eSwQRSwRwdiCh4tWO3kYIe+KaIn3Re9zMf2
	 jOHWWuoju6HLQ==
Message-ID: <sashiko-outbox-244732@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v2 10/12] uaccess: Refuse and warn in access_ok() when
 current->mm is NULL
Reply-To: sashiko-reviews@lists.linux.dev
To: "James Houghton" <jthoughton@google.com>, "Andrew Morton" <akpm@linux-foundation.org>, "Alexander
 Viro" <viro@zeniv.linux.org.uk>, "Arnd Bergmann" <arnd@arndb.de>
Cc: "Sean Christopherson" <seanjc@google.com>, "Paolo Bonzini" <pbonzini@redhat.com>, "Jim
 Mattson" <jmattson@google.com>, "Jens Axboe" <axboe@kernel.dk>, "David
 Hildenbrand" <david@kernel.org>, "Thomas Gleixner" <tglx@kernel.org>, "Ingo
 Molnar" <mingo@redhat.com>, "Borislav Petkov" <bp@alien8.de>, "Dave Hansen" <dave.hansen@linux.intel.com>, x86@kernel.org, "Catalin
 Marinas" <catalin.marinas@arm.com>, "Will Deacon" <will@kernel.org>, "Paul
 Walmsley" <pjw@kernel.org>, "Palmer Dabbelt" <palmer@dabbelt.com>, "Albert
 Ou" <aou@eecs.berkeley.edu>, "Madhavan Srinivasan" <maddy@linux.ibm.com>, "Chris
 Zankel" <chris@zankel.net>, "Max Filippov" <jcmvbkbc@gmail.com>, "Dinh
 Nguyen" <dinguyen@kernel.org>, "Simon Schuster" <schuster.simon@siemens-energy.com>, "David
 Sterba" <dsterba@suse.com>, "Alexei Starovoitov" <ast@kernel.org>, "Daniel
 Borkmann" <daniel@iogearbox.net>, "Andrii Nakryiko" <andrii@kernel.org>, "Eduard
 Zingerman" <eddyz87@gmail.com>, "Kumar Kartikeya Dwivedi" <memxor@gmail.com>, "KP
 Singh" <kpsingh@kernel.org>, "Matt Bobrowski" <matt@bobrowski.net>, "Peter
 Zijlstra" <peterz@infradead.org>, "Arnaldo Carvalho de Melo" <acme@kernel.org>, "Namhyung
 Kim" <namhyung@kernel.org>, "Steven Rostedt" <rostedt@goodmis.org>, "Masami
 Hiramatsu" <mhiramat@kernel.org>, linux-mm@kvack.org, bpf@vger.kernel.org, linux-trace-kernel@vger.kernel.org, linux-perf-users@vger.kernel.org, kvm@vger.kernel.org, dsterba@suse.cz
In-Reply-To: <20261202023920.595207-11-jthoughton@google.com>
References: <20261202023920.595207-1-jthoughton@google.com>
 <20261202023920.595207-11-jthoughton@google.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
Date: Wed, 02 Dec 2026 02:53:16 +0000
X-Stat-Signature: htdino5c5o3gehkitt4pd5ig6sn3hmfy
X-Rspamd-Queue-Id: 06D7BC0010
X-Rspamd-Server: rspam02
X-Spam-Status: No, score=-10.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Rspam-User:
X-HE-Tag: 1796179999-709654
X-HE-Meta: U2FsdGVkX1/1X3bMgCb0VTRm0zkvj98SaBl/j2vCh1NRMWGvHKEHQjyzXqFv+sQwJSQmvPZXp0/ARndMAroICw7z23yhycUvyuLQf8e+OT0KqydgoeiqA3x0C0A6PfddwLS8QxrWozQlWfo2MJU7sjugJxLkmAIjCbmqrqdmC6/N0JZ+P6Yg0C6ZZ56pa0Hx/dYoLGVnVcnM4uP75t9z8rSxCCG4Zq/YUcgzkcgwmcNeJ+xIODADoAnSyIDxKv4RzBcqbEciujboopFwbqv3ymKoutlXHjtW9KDbSv/02nWhalpuxzcuJEnIcGWWXxEs/fQJiMy1EBw3Q6WaBFqZiedIfO7C4YbP4MiiADEqcneEvhyHmPY3GpKjmLRoK9H5an44JNHwLCHsaU+pFAGoFPyZBw1vD4V1oL4JtbNfXKFepPaC0zdjTI1A7/cN6HJ9UnqF9O58xNtfjq8blAMbsL2GWutw05GqK/TJ0bb2HzNF5HuuxUgmSfPNcoUc+4FTZN7pb6uCY+cwZI1tNTvu52efvqXoSsaZBDKM1hXqTpagUk7O0EEPTdWHqjTcEyS+titaIqxITpFPQTiCGF6kGhCx06Q9mkBXmbEjvKtTHCNq81ZDyFsIW1gSMHU52ViPcWaJ8WMVFSCxkqTUINYp+nWPkjYi/WDsTis5d3YbX3jjjusHIzmMLjnx4gPz1usOXRZy3YJsOi0vwNkhqn7cAD96pTWFL+5iMLJofuLRB0vKrCFyfu74W6HaEuXuol3c9HPCzwz5x6Ys80KUwLk3eH1fEl1idfC9B8CO5SPozx5HF05gjO1WKLv9t6eaCz8Gtopm34YG+4/8Kesd5FIatEPQ807oGlKMl7VaovgOLuccxNuwIaNAdbtNlgJZse7f+4sU1VnpGOJwUPNdWjtIpd8s0qkD+V1H+PE8KEryEPnlOCePnSITtSvzYhraJbAsM3ekscOlzn/JHjrDV/Z
 S7S/Bmlf
 ug48dtv9N55vBsUR03Ce5z9PNvpMKuccvxaOURsn8SulweuA75VLOAqd9hcAgjIAuX/pviHuUsCFM0hw29Z44UD+eBqoi2QjuwJh1HK29bwjg/0M0YOwiRETn8CMb5Qje7AObb07oz/elnSH4QyZNPz9D/TmcMsygTLaHIbedIwF7/LnaD2cKorsV9b51ZTev4afj/t3HvA4GLhdj4G4L0Sl9g6PwbX0sB+7g6AYeGi0LrTUJHpajxZs1HLIuVImclKTL/NdrLP3nxlqdLnif7dEefAEQyZQw3fctv9rh9moGaaFLX9vrv/clDOyTfWi904+NeoWVNVkAAwrxu7B4872GmvC38r28BMOVcg1dxdfx0xtZFaDORG+GoZAej3OMobfpbcv1ysCFGQXHZJfgUFJyW2zDIBvMCddSOxCfTo2n4Qkyh5FDOLnivt882aXLbakQzadc8U0SrwVCWbaqp7XMJCyHN4/F6eNUCQry1lMK6vg55VrAylDi1K1B5638vV7XVgOiaxGoClB8Osac4okqdM0lmWQVt5IqH1qWCRsvliZkacoIO/I6eY+wJ9NAC25XZKXmt75DSfxNIqNMBdfmZ6ofixAk8lEOoXfOkHq1MTsnlC8IFtC4DN3fTSM9DjaFjsYRzDYmgF2yqhvqOoZCOu/pF5SvAuiiDcRc9Wa8sTtqn2aDKYruVIdn2EuZlgfKzBuTdyjiF2+eobTn7vBlEbuS84Vxsgrp3z6/8QdXQnfpa40ebAg7oktMw2yqgbMYh1S4xtTRmSUPPVHtWZo6wtuEfpTO2SZu3oslrZ36ZhEXStKYX8EaYzqTGM6Q0+8rnMx5X68FaPMXDHZX75w5v/ajHwNKNWZDJ4Appxre4hw=
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1
X-Archived-By: <archiver.kernel.org>

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Medium] perf: arm_brbe: false WARN and broken filtering in
  filter_branch_privilege()
--

commit c51cfe7734b475135fde7076d5f8a8f55775551a
Author: James Houghton <jthoughton@google.com>

uaccess: Refuse and warn in access_ok() when current->mm is NULL

This commit adds uaccess_without_mm() and updates access_ok() (and x86's
clear_user()) to warn and fail when current->mm is NULL.

> diff --git a/arch/arm64/include/asm/uaccess.h b/arch/arm64/include/asm/ua=
ccess.h
> index 9f5bd9c69c249..6ce7d0fe3bf9c 100644
> --- a/arch/arm64/include/asm/uaccess.h
> +++ b/arch/arm64/include/asm/uaccess.h
> @@ -17,6 +17,7 @@
>  #include <linux/bitops.h>
>  #include <linux/kasan-checks.h>
>  #include <linux/string.h>
> +#include <linux/uaccess_mm.h>
> =20
>  #include <asm/asm-extable.h>
>  #include <asm/cpufeature.h>
> @@ -37,6 +38,9 @@ static inline int __access_ok(const void __user *ptr, u=
nsigned long size);
>   */
>  static inline int access_ok(const void __user *addr, unsigned long size)
>  {
> +	if (uaccess_without_mm())
> +		return 0;

[Severity: Medium]
Does this cause a false WARN_ON_ONCE(!current->mm) and break branch
privilege filtering in arm_brbe's filter_branch_privilege() when a PMU
interrupt fires while current->mm is NULL?

From the PMU hardirq handler (armv8pmu_handle_irq() ->
read_branch_records() -> brbe_read_filtered_entries() ->
filter_branch_record()), filter_branch_privilege() uses access_ok() purely
to classify branch record addresses without accessing user memory:

drivers/perf/arm_brbe.c:filter_branch_privilege() {
	bool from_user =3D access_ok((void __user *)(unsigned long)entry->from, 4);
	bool to_user =3D access_ok((void __user *)(unsigned long)entry->to, 4);
	...
	if (from_user =3D=3D to_user)
		return ((entry->priv =3D=3D PERF_BR_PRIV_KERNEL) && !exclude_kernel) ||
			((entry->priv =3D=3D PERF_BR_PRIV_USER) &&
			 (branch_sample_type & PERF_SAMPLE_BRANCH_USER));
	...
	if (exclude_kernel) {
		if (!from_user)
			entry->from =3D 0;
		if (!to_user)
			entry->to =3D 0;
	}
}

When a PMU overflow interrupt hits the idle task or a kernel thread during
CPU-wide branch-stack profiling, current->mm is NULL.  Both access_ok()
calls warn and return 0, so from_user =3D=3D to_user evaluates to true even=
 for
cross-EL branch records, skipping the address zeroing of excluded user or
kernel addresses.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261202023920.5952=
07-1-jthoughton@google.com?part=3D10

