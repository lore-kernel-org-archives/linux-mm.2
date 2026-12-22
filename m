Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 6BA0A606A31A
	for <linux-mm@archiver.kernel.org>; Tue, 22 Dec 2026 20:58:58 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=dTPFzntm
Received: by kanga.kvack.org (Postfix)
	id EA4796B00EF; Tue, 22 Dec 2026 15:58:56 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id E7C416B05B0; Tue, 22 Dec 2026 15:58:56 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id D92AA6B05B6; Tue, 22 Dec 2026 15:58:56 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0016.hostedemail.com [216.40.44.16])
	by kanga.kvack.org (Postfix) with ESMTP id B90586B00EF
	for <linux-mm@kvack.org>; Tue, 22 Dec 2026 15:58:56 -0500 (EST)
Received: from smtpin22.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay08.hostedemail.com (Postfix) with ESMTP id 247CB14027E
	for <linux-mm@kvack.org>; Tue, 22 Dec 2026 20:58:56 +0000 (UTC)
X-FDA: 85572833472.22.C43E198
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
	by imf11.hostedemail.com (Postfix) with ESMTP id 9819040016
	for <linux-mm@kvack.org>; Tue, 22 Dec 2026 20:58:54 +0000 (UTC)
Authentication-Results: imf11.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=dTPFzntm;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf11.hostedemail.com: domain of bot+bpf-ci@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=bot+bpf-ci@kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1797973134;
	b=Rbm6nKHVufHRLs8cvRAd4y+7yYxR9Xn6Vqf5wQlGipormG9nohBoXZS3eok+C830T25JfF
	JZ/rD5SZyhxsglpUKDzPVCYMx+yEfQpFFuw5PmhYkrW/g4pB56i/iJBsl2Jhw6mBXbe8lF
	G2Eob0Oj3WwHuf40l0MIpyGhKuEJUGc=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1797973134;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=wOX89abaI9ShWE3JetmOKuSxOVl9TcM8YL8+TmwiRkU=;
	b=vCmIMTULD8GWK737Lmvdvti4Rr0simdKtz1To8rB+9U7njSrUodj2pyulT2Gx2UATV5wXz
	4RkNOWYebadfI5CZnS8DmPZVd19W07gh0Tv7TvOsg+tL8T2cfyXcfVjB/4Z9BADSBXCxo7
	iMryM730NHLu7CVCahHrYD1aXBw/5Gw=
ARC-Authentication-Results: i=1;
	imf11.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=dTPFzntm;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf11.hostedemail.com: domain of bot+bpf-ci@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=bot+bpf-ci@kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id C82D8407AE;
	Tue, 22 Dec 2026 20:58:53 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id A5BC61F000D9;
	Tue, 22 Dec 2026 20:58:51 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797973133;
	bh=wOX89abaI9ShWE3JetmOKuSxOVl9TcM8YL8+TmwiRkU=;
	h=In-Reply-To:References:Subject:From:To:Cc:Date;
	b=dTPFzntmR07Af6QM/aAQU5nF65xy2xoM6845RqXndYVsLqz85wBc0s8SdTi1T6epc
	 4O8XGUYtf4LOXLffO9RsDVEnTVjOUvvtH1rmppxBXsatksvLUlYVcmt48kUI+pMsOf
	 5ux023I32BRdA5+GHPeGtwqC6bsJog4+Jamj8wd/hXkhFlOohGLmIPdjbBr6hJgFMd
	 ZBptQW08EYxX7wHGfaqfzVVEeokx18wtcRJ7Hj/QudgBLneU1xWsmE7gwQs/MLKYSb
	 ekaXXlQXrDmBLh5yo65XTFvTjn8FzqYcogIrO02EHLqFOmCT1ys1g+DTRleqyVdXQ6
	 4nWEd9nBEQS3w==
Content-Type: multipart/mixed; boundary="===============1046511804571981957=="
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Message-Id: <c99f41b52f1586afd7bfde2c13ddf09fdad20a3e151ff548471a56b004555241@mail.kernel.org>
In-Reply-To: <20261222001419.2966196-1-weihsu@google.com>
References: <20261222001419.2966196-1-weihsu@google.com>
Subject: Re: [PATCH] ARM: Enable 64-bit freelist cmpxchg for lockless SLUB
From: bot+bpf-ci@kernel.org
To: weihsu@google.com,linux@armlinux.org.uk,vbabka@kernel.org
Cc: harry@kernel.org,cl@gentwo.org,rientjes@google.com,roman.gushchin@linux.dev,hao.li@linux.dev,akpm@linux-foundation.org,linux-arm-kernel@lists.infradead.org,linux-mm@kvack.org,bpf@vger.kernel.org,linux-kernel@vger.kernel.org,weihsu@google.com,stable@vger.kernel.org,ast@kernel.org,andrii@kernel.org,daniel@iogearbox.net,martin.lau@kernel.org,eddyz87@gmail.com,yonghong.song@linux.dev,mason@kernel.org,ihor.solodrai@linux.dev
Date: Tue, 22 Dec 2026 20:58:51 +0000 (UTC)
X-Stat-Signature: kiwdae6znmc9k7rpto3gppofhce719it
X-Spam-Status: No, score=-16.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,MENTIONS_GIT_HOSTING,SPF_HELO_PASS,
	SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-Rspam-User:
X-Rspamd-Server: rspam10
X-Rspamd-Queue-Id: 9819040016
X-HE-Tag: 1797973134-845531
X-HE-Meta: U2FsdGVkX18g8jluQqJ+QkhHJi4KyBvQ0Tci6h0EEN3vozHIQ8NSgr3J+8xDblpc5R8dGCdZKFtUMHP0vpkTNMI7DYlFuu4+Qv3RrtGrgjFuOuHJwtelLdDPkwkyPTl/yevJKJ4FKzezIXV8zDHMMJ+PVAhgHQ6Yb1T3GmcOqdnNe6DLSrQn8xMHw/2u1Y1M5zEOKthGoS5oM+Fv96fpYNZBT6gWXE2Sxtyu9XgCLE723rH4Z/YN+RQx0MeSTM4KgRa5MvRHXHA/B7mpc3zVucHECyjoKmtpdXHx1XZu/UMQXrdVMzSYWpDEbEeI3WjGSA5hBEgaUtUec+UVFD/rsLt3WvbdcnZd6j7i8IwxhgJD995FI9uM/oaPDxoqvGNtjSuffL1FCfYABaV8mhyPM0jLeQ+5eWYUhPZtIgGOy4XQi10dlZew5tmBEw2p8WvJrPxRpLCqmSGXQrl/hOPUT4d517BxZBydZ6TZ9U86Ssg2/kcfANtdUhaYntDtwbFQKWGgbSshLk7vxxjg4NLIbeOEGq/ZkhPosuwXf0hBYEtD9nzxw9uSdpmcN6vi0LbrMKVn7sBle63FnnV/SLygdNFqzYjjAfZRSP9+EomDPH/Y7TPmHFKozmJRtPZpNXzyICxD+boPboPa5EEZqxdmJ1O8384a4ffZIQS2G5eJterZS7fASW5cEXnGBM3l6b5xC4wRytFj+JHL2zw7XuPVuHQz4OBUoGrc9PiBSXgva9epfI+jFMt0qg8hrXnWOvPsFK1nkbqZmKE3LQlbVCG2eiTbVMNNmQjsLEd8cJkjqxS75sCxKZi5BEil6da7nHg5hoazuwHC3pakHc3o6F2hznKOBUXZmwLvMOi+DZcDroomo6kWWX/pPQNShl1VxlBYNmjSO/ZMEfh42I4Pvd70kxXHoYWkxUITJRwyKh6fDfrGNsHLYk9I78dRRHIZOXLvBXmL+QzV0Ex+DhG4nhu
 Z0YR8XtY
 NUIUA8wljLJcYA0MTJzbsxVlR5aQNHaMRJAis98WlFUFNtJg1rEG564yej9NwAxFUYryZRxjgNvmmzMb9hFU86Q5jyfLhSfYABPxz7lQcBmRd6fj16Cq/nikU4AwlP0w86ag01zUd4ksnTu85QkzLIT/beffZdyjPD7vn3zuoZ0dwlbjIZzAqnHhis9XJ5TIvDcGTlyx8GhmXVr8/tWTeFymELT5/WltG2Hrv2Np2wTfqAckitrs4eAPsFdZU3H7F2n0dsTVVoJMfbbsCzH8mfkvGkof4BdS9q/iKTYwaeq7dHPFYDYqBAlhp/MhnoU4DS7m1EgtdPmoXNH8mmEd2lcqjNCbRh/C53CzE6TToDneMw4NkxdhmT8GrLOm/9aM049y0bzwpzLR3UaaGeo8VJo+/utyHhUF6FhArjLY6Aso4s2DzE76UcRkYyyOOjnikMWeNsAr1EDLpKsX/6xrItMDS4AHqOfBQuANa00pEBpV7Vss8CiCgE9+vZtkfvaSnUZW1XX2Ex7HKD/zZvw1088XD68Wim0Ue3zJHfKleQL3yHQ1Z6xFDAXemf/o2diYFcZ4fSlm4y6MB8eAtMvIxvOil5W/ThDt3NmAOCNkRQZct3kKckdd6Hn84G0bEnTTcnjDEFqKfHnxpsBiXaND9L1tgm4F68ATspcP2ME2fz4OJmHS6kOXLsZ2XBw==
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

--===============1046511804571981957==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit

> ARM: Enable 64-bit freelist cmpxchg for lockless SLUB

TL;DR: Nit only: the ARMv6K/AEABI condition is duplicated in cmpxchg.h and the
Kconfig select. The review suggests using !CONFIG_GENERIC_ATOMIC64 for both.
It says this isn't a bug.

> diff --git a/arch/arm/include/asm/cmpxchg.h b/arch/arm/include/asm/cmpxchg.h
> --- a/arch/arm/include/asm/cmpxchg.h
> +++ b/arch/arm/include/asm/cmpxchg.h

[ ... ]

> @@ -280,6 +280,10 @@ static inline unsigned long long __cmpxchg64(unsigned long long *ptr,
>  
>  #define arch_cmpxchg64_local(ptr, o, n) arch_cmpxchg64_relaxed((ptr), (o), (n))
>  
> +#if defined(CONFIG_CPU_32v6K) && !defined(CONFIG_CPU_V6) && defined(CONFIG_AEABI)
> +#define system_has_cmpxchg64()		1
> +#endif

This isn't a bug, but the commit message describes this condition as the
inverse of CONFIG_GENERIC_ATOMIC64, and the same condition is now written
out here and in the Kconfig select.

Could both the #if here and the select in arch/arm/Kconfig use
!CONFIG_GENERIC_ATOMIC64 instead?  asm/atomic.h already gates the ldrexd
atomic64 code with '#ifndef CONFIG_GENERIC_ATOMIC64'.


---
AI reviewed your patch. Please fix the bug or email reply why it's not a bug.
See: https://github.com/kernel-patches/vmtest/blob/master/ci/claude/README.md

CI run summary: https://github.com/kernel-patches/bpf/actions/runs/51162830483
--===============1046511804571981957==--

