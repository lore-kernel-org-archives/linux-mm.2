Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id EE258606A31D
	for <linux-mm@archiver.kernel.org>; Tue, 15 Dec 2026 20:30:36 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=foUP8cII
Received: by kanga.kvack.org (Postfix)
	id 1EC596B05B2; Tue, 15 Dec 2026 15:30:36 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 1C41C6B05B3; Tue, 15 Dec 2026 15:30:36 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 1007A6B05B4; Tue, 15 Dec 2026 15:30:36 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0016.hostedemail.com [216.40.44.16])
	by kanga.kvack.org (Postfix) with ESMTP id A35516B05B2
	for <linux-mm@kvack.org>; Tue, 15 Dec 2026 15:30:35 -0500 (EST)
Received: from smtpin04.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay06.hostedemail.com (Postfix) with ESMTP id 3BA02A85C5
	for <linux-mm@kvack.org>; Tue, 15 Dec 2026 20:30:35 +0000 (UTC)
X-FDA: 85547360430.04.39ADDAD
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
	by imf22.hostedemail.com (Postfix) with ESMTP id 85BE3C000B
	for <linux-mm@kvack.org>; Tue, 15 Dec 2026 20:30:33 +0000 (UTC)
Authentication-Results: imf22.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=foUP8cII;
	spf=pass (imf22.hostedemail.com: domain of tatashin@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=tatashin@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1797366633;
	b=FA/53tvFGZPAleb1PmUMajxrYsWOz2puZxPwyXz3xaXMX2JU9KKEJkkfSaK7nB4YeCPJmk
	GZfbAiszuGXXrsybwIwIQs+NPDfqlfzBFr7D5oU2DRbFicQbuZwSzvm77kN8Qpv7z+ViFQ
	kabGcCujunJFG0hxrUx/k9I618hhMqk=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1797366633;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=b6de/tiZqqv2AoV0Di1cF3LsfNe9fxAywHwrNag/y6g=;
	b=3rF5M027S16QLjlw22rMgOoDpqC5VnDyBdQVKQBUrAt5H/cPyM69aO/m9HycoVmfi+JbvK
	2b/KFTHJhf40yQESN865eUfi5UkiNgzFsSuI4YJ0khgU8HzvFa+1UAXNhu669+GXg54+PI
	zF+RLozPjC9847blhWmXw/ZgiL4wVzY=
ARC-Authentication-Results: i=1;
	imf22.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=foUP8cII;
	spf=pass (imf22.hostedemail.com: domain of tatashin@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=tatashin@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id B5C594224C;
	Tue, 15 Dec 2026 20:30:32 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 159F51F00936;
	Tue, 15 Dec 2026 20:30:32 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797366632;
	bh=b6de/tiZqqv2AoV0Di1cF3LsfNe9fxAywHwrNag/y6g=;
	h=Date:Cc:Subject:From:To:References:In-Reply-To;
	b=foUP8cIIIumvc44AfMqO2C6m9CBw8XPamRNFe/eFjyAWAUqXCDjGEiytQASIxhz/H
	 n8S6a1Y9mG4VUFZTVbkHIaqtR6vXYimuRLUSDmGw/hzwVg/AP4T5wDGEtnUmiuAWZT
	 cHtZ4rmZAyvJq17NhDL5OIJgDefRg/E/7ylwFPlWPU694R/1IC8Uv0gV59QNDF6r++
	 0ogC5vYSXGPjfi6Enypnu73ndfLZKbiS7ill3nJLJoMxWKQCDrXqK98I3rWMHZS0MP
	 rTdv+zqItIx4e5IuG85x576a9yjmK+KciMnaEnyW4XyH6h8Fh/83vQ1k+Id/c87KLm
	 pPCiKXAS70nqA==
X-Archived-By: <archiver.kernel.org>
Mime-Version: 1.0
Content-Transfer-Encoding: quoted-printable
Content-Type: text/plain; charset=UTF-8
Date: Tue, 15 Dec 2026 15:30:29 -0500
Message-Id: <DNLLAMKH8TH8.3CZBYGNU1VMFG@kernel.org>
Cc: <rppt@kernel.org>, <linux-mm@kvack.org>, <linux-kernel@vger.kernel.org>,
 <kexec@lists.infradead.org>, <pratyush@kernel.org>,
 <liveupdate@lists.linux.dev>
Subject: Re: [PATCH] MAINTAINERS: update mailing list for live update
From: "Pasha Tatashin" <tatashin@kernel.org>
To: "David Matlack" <dmatlack@google.com>, "Pasha Tatashin"
 <tatashin@kernel.org>
X-Mailer: aerc 0.22.0-39-g5d7784875be2
References: <20261211042352.276765-1-tatashin@kernel.org>
 <CALzav=ctxCAFwh8j9bLttRqg3DeMwhek6571NJiNNBjOYM9Nkw@mail.gmail.com>
In-Reply-To: <CALzav=ctxCAFwh8j9bLttRqg3DeMwhek6571NJiNNBjOYM9Nkw@mail.gmail.com>
X-Stat-Signature: a6ao9k8aez7kaak6op9k4wzc9oh6i8dd
X-Rspam-User:
X-Rspamd-Queue-Id: 85BE3C000B
X-Rspamd-Server: rspam09
X-Spam-Status: No, score=-7.6 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS autolearn=no
	autolearn_force=no version=4.0.1
X-HE-Tag: 1797366633-102874
X-HE-Meta: U2FsdGVkX18nyVhruy9u3gwEopIgCuLbFkREYCZCYHCszbID4++Q6hDVc7NVp/X1Co63cz1gsMlim8+UDHAtU/paL/DWGF/XvEHtrXPAYYi9GRNzCK5+f+nM62fTyhZsNH8tTxxH4pmFG0utXmyAyTcBN0ZoQl3jlLDIqc52A25eH6H/kAa9FeFUnKLMd8234w68FQYz0jEwB7viia/1Rws4Xs9JnenrgUS5Z8Eg1Z1YdxZxs51eRaKV0Hy4c0lKI50+9mRuYkv8nGFR+ulS1xIlOjqJFxGMPAkt8Fdaq1LNwmnHySnTOPqKNGq0ihXWttIq7B++L+Ae13Ewvmw9tJiGsu08zjjAiBGqDQ6g0GpCj7kU2XXopGeumSpkenG6HdFkxgAtx7qQH+dNF1mXPTs2Y8Sk1SjfyEpmYLXg5U2fAHavAeqJtZVhJaMphYTG4KYuw/V9KDzzAcKk1GPOE9lxYNJ7KQudal5DkRQZQaf11XUePkDOCJELHTBlCSR4Oh6gPIJkoMwzqJ+340sv5fS8zB0MLnihwPijGAjAi3SnGdzJ/hcehR0N3giI4Wt51a5cmHLpJJw7/syN4qia2SskRSjAxgxHyd/hZCNKdVj/UkYyjDFar9Y10yMwUgvp0klUaTrx3OEvxrx3euGJux8AsLfqgIWH6PFlcpb93dr/pYgpPVYa6bxDP3c+9YAZw2LeWD6OC4lME2posW2al6CqN8PFxEtzsqKyCmAnWvML1sFLP6IlH+Tn1FeTXGS5l/Z4EryjSnL0AXcZQxZKXxLoOvXeaC5yzTnzJpY4ZXObHT3lG4CMnIwYLxtLF4dy16E0918T4tX9U1Cw+fwLK0QmN09KBhgsaesN86bwP8fzGx2rvazLc0f8NkcgipdIj/SbKOokQOfx56z/JSV/YUfoF3WzVmT3Slx0iOq3897hw4PirP89Pz+ajF0rezLFJ6W/a7bO1+ES47AYGZt
 eJrb03yZ
 ZeWp8PrjNvgvEgMskXTpT9pqR2Wa9MLgln06Lm7S6X43FiFSHKs4Vc9XUXMcy93pxe4ixNDOeMSjWi5bs6ErsrhLXYqNbb35m2bObsgj4QgVY0GzVhutV2XqjOgyxTeAq4FgJWUfDmKmbxmoYzhwWFvfH3NuqMw51ErBuNfcl4FZIhFVNOHtszGAmTJGlMbeVdsY/HE1tKERAN9jcI8fF/sdWx06aaPMP4vUEo5kdiR0aOR3doCuV3ihnhMClN6M2A+KsTEHTd5J42HahyRgtaXCkhd5liuMSO+q526v/rCYzasaSqlLU3moPtGr+hdZ1TuIvGLMKRd5hDVQOwYECa3EJ0ZEFPsVOiijvoTNN5igmz+3AlApkvH2t6IYgby1A7y2z+1IfSlMy3ucw7Tcc3nPpNrBYRNjEJlJeovLpMVvkqeu+252Ysesq8dbHoyibsBQlekz150SU8Y0KuR47JRq7QdHszn0Qrl2maibozmNqQSZkvidQzftImm34sNRUOyMuPwAhf5HOjEEIDJcxXx2xehXbZPAFNMK6/H0k8yLDd5aJCoI6EeJ0Rg==
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Tue Dec 15, 2026 at 2:54 PM EST, David Matlack wrote:
> On Thu, Dec 10, 2026 at 8:23=E2=80=AFPM Pasha Tatashin <tatashin@kernel.o=
rg> wrote:
>>
>> Live Update has a new mailing list at liveupdate@lists.linux.dev.
>>
>> Replace kexec@lists.infradead.org with liveupdate@lists.linux.dev in the
>> MAINTAINERS entries for KEXEC HANDOVER (KHO), LIVE UPDATE, and PCI LIVE
>> UPDATE.
>
> Will you be enabling Sashiko reviews for the new list?

Thank you for the reminder. Yes, I will enable Sashiko reviews.

--=20
Pasha

