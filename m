Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 07B52606A338
	for <linux-mm@archiver.kernel.org>; Wed, 23 Dec 2026 03:23:43 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=KJbNiwhm
Received: by kanga.kvack.org (Postfix)
	id C17956B05BF; Tue, 22 Dec 2026 22:22:06 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id BC8EC6B05C0; Tue, 22 Dec 2026 22:22:06 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id ADE956B05C1; Tue, 22 Dec 2026 22:22:06 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0016.hostedemail.com [216.40.44.16])
	by kanga.kvack.org (Postfix) with ESMTP id 82BD86B05BF
	for <linux-mm@kvack.org>; Tue, 22 Dec 2026 22:22:06 -0500 (EST)
Received: from smtpin23.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay08.hostedemail.com (Postfix) with ESMTP id C2D7D140566
	for <linux-mm@kvack.org>; Wed, 23 Dec 2026 03:22:05 +0000 (UTC)
X-FDA: 85573799010.23.E5879FD
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
	by imf17.hostedemail.com (Postfix) with ESMTP id 22A454000F
	for <linux-mm@kvack.org>; Wed, 23 Dec 2026 03:22:03 +0000 (UTC)
Authentication-Results: imf17.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=KJbNiwhm;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf17.hostedemail.com: domain of sashiko-bot@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=sashiko-bot@kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1797996124;
	b=R3hvAmcXFst9mPjeYsse6w+xaI+nDFabnM3SSj+CghSbX+5OVi3G11R4PkIwr5UjOjyNQO
	UeCbg9ifqQ83cq+O6hxkE4K8ZLkmSQ2NSU+4T6KbP3UDOhEQpzTGX0zJnISKSjPRQIIw94
	FBTG0pP5R0UAo9MpQBLYnAhoE/Btop8=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1797996124;
	h=from:from:sender:reply-to:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=fRnX17L+kNDGKG/C4QsBcPDTSUgUK51O6v5++7l+0BU=;
	b=FqHmUpMYVaPqnVQ78kMvamWQeAUKfnBLudgzXZC3tvZQNpHq+T0f+45zgfT+4j65kw3zW3
	yZxY6FSJpENt2UxrI2zYTh9bUvX0NZFOCj0dL2dx4cr4sho2Fv36qpfkFJDPk9qgvWfmpX
	ZnGIPLY6f0IH723iRT2ZW+1ukHZVMR0=
ARC-Authentication-Results: i=1;
	imf17.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=KJbNiwhm;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf17.hostedemail.com: domain of sashiko-bot@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=sashiko-bot@kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 5DE5841662;
	Wed, 23 Dec 2026 03:22:03 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 09ED21F000D9;
	Wed, 23 Dec 2026 03:22:03 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797996123;
	bh=fRnX17L+kNDGKG/C4QsBcPDTSUgUK51O6v5++7l+0BU=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=KJbNiwhmyHTgFkGoezu7CGcJH6ShG1YtgtJ0HeUipZD+kXnVDBfjlovyo2djVvaDj
	 GCUY8wKPkvxpr8KQcGqXPtrWj6dO+bDhDTPrwztj3BmoQkQmBzlk2ZvKkGw8pTLXPh
	 Hspd8IvFWvnQYg7s9XKrqvHrXajK/ywR5x4NpNnRQ9kCgLUJOCNq4zFVaR732iShPH
	 W8PVo0j4QNYTgaJCqRfHlrHLSLZPs0m7Gwl/4W/slbAqjPDeDBI3X5VLVeAsyejKQ2
	 yvEtaJPpEYk0XbRseFPH0pc6m+qekuBE06onDxpsDqoeFwcq87bhZe4CYXh3928EVs
	 MUvbQIzikfurQ==
Message-ID: <sashiko-outbox-285359@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH 21/45] maple_tree: validate and rewind active state in
 mas_empty_area*()
Reply-To: sashiko-reviews@lists.linux.dev
To: =?utf-8?b?TGlhbSBSLiBIb3dsZXR0IChHb29nbGUp?= <liam@infradead.org>, "Andrew
 Morton" <akpm@linux-foundation.org>
Cc: linux-mm@kvack.org, "Alice Ryhl" <aliceryhl@google.com>, "Andrew
 Ballance" <andrewjballance@gmail.com>, =?utf-8?b?TWF0dGhldyBXaWxjb3gg?=
 =?utf-8?b?KE9yYWNsZSk=?= <willy@infradead.org>
In-Reply-To: <20261222031645.121343-22-liam@infradead.org>
References: <20261222031645.121343-1-liam@infradead.org>
 <20261222031645.121343-22-liam@infradead.org>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Wed, 23 Dec 2026 03:22:02 +0000
X-Rspamd-Server: rspam11
X-Rspam-User:
X-Stat-Signature: ykaohmhpbyqca4q8y1cdk1a93bgeecrt
X-Spam-Status: No, score=-7.1 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS autolearn=no
	autolearn_force=no version=4.0.1
X-Rspamd-Queue-Id: 22A454000F
X-HE-Tag: 1797996123-56938
X-HE-Meta: U2FsdGVkX1/jqnJ5nnxpwGb06BOeu9G8KDPKBkjNxJQzSdJMyWXrO3YvObvKo4hxeCp9OYcQ8a/4Rz5636bHf+uEJvXmZEbE5BympjmvNnnjJiAEinXgWBoyudvJjtPfHQeeIFSk/tYwZtgxFZcWvgs4mIbzc0BnIAhzsZGXuOggU2zM1v1SU4gJ6XIdZmYKj8uopN+45G0WPlSSod0lg0DBKmvAheMX6nAVc1rPfgd1Iqj2ha0MMw/79mWYLUFmsOKrfGFp92sE+M+fM6ue/8/M5IAH1kieulL3lPgsHvQl2DtJQn9XC9iGrM2NYbKg8Gmg4NeRSdHCrK279xPdBGAtQ9bsI75Qs/GXG98lAb8lL8QU8GxEYwX8kp3LoMeZbiYEYx6iOMtAjHBpwQ+766LjHzWKrwFkzXq3XF3TAgdj+vtQygtiafi5sS08Bqfi94mPDt3fPc51cJDwL67O03eBDWcBTDVN+D4BSdWnzom0FXej8Z5li+JDInYx56SGM/brFHC2LjPNTTw2273Q7QM9n21qunIX3InQMPPUPLT81ubRJYMjgeTLnHIQMa08Hz70dX/vynFr2u+Z62c6uAndP/K0sRtXJwX+oCtZDqq3NSKQqDTp2TgaQMzcfkpWtyfxNYbQF/Ne5TnasdLsOQ0BtbdNaQKa23Jcl86w9i8elC0eoqfX/VuWDbB68VuyXhlaXjpMoJJNgEPOAI47EBpDkzL2kdtS76XA9FqqjQRJEXNK2AD0Zas4/Kz3rqtzBTcX6uT+lZ0maz8xu7I/43dZd9Sj8yQ1pVRiWrjaKk/lUzMwJmDF47/6WaFW77oS2X1ZE4csnFu0IB5oybi+ro3TCgRLP7tWb6sxoYyhR7M/1n7Oy5k/PbhpLBGth+xd1PcbY0UKsvAJhfpkyVWbpS8GHzrSqplFtoREDOGhY/rsqip423yvKkXdt21lUUNnZv52J5TW1et1Ot0IpTg
 cxSIHpa3
 OGM64hnpS2CeADWpvoWORO1NKHAPpb7WoU7scTQG0ixGL629fcZ82lf/ukZ/jrLGkd9WXFM1YubLdz9Tc/gRm7klSN66BqA8hL6/AYlLmc6ppPqbdcnFWj68ybzbwfp0jGsfgGvxaZVX51hVyiWk4jgxDqHNl6E61pANgjtgeVQ7pQBd83FXYMLQvrIYH+BYYZKrYq7GqjYQvLIbDmj3zxwunVXSbPxZDV5LiqsrtWOoIZo+e2nusxoVRZ0mI1hZ93GWlaJJT17uG9arhSb/tSn6tQ6AF7o0u5iHxR3kn/7NzR+hD4eFgBLT8vbzTkRm5l8hqpeNl0cU5wWLu4y5xt3Y0H98QDcs25R4DFLhxvG2asOSyGiooaXrdZ+u+nhufrrDU+Ar38PlpIjzqxUEcqEMdamKLZhVIaUKQadzovSa3Ea7O0EQJszd89iuAK4Cd9SrDzJH7TB4dJBqVHNalhBKmr20RumqQz5Q9sVqKMT7Z9z1KI2GAZ+ATAZnZOn6UDfk4h229gewO07PlEEWSHbKoqVffYm/+CfXJzPeoSG26x6Z4B2J6ahFNBPgOyOjncHJdah4zxj3I+OV3aEutTfPMH89ZYOlbCaoP+ha3UNwCjvO9UIj0VfBM9eohGHKV1s0Wpg66EWt/TvI4TcreWx+RAfuWxpIYraqEY7/XK/58VENARJVON4emo3IAl8ZUQocY3Ie7nCP+xPmxjpDd7WA7t1nO3R5XYu9fkV9H9mjxi9vY3jWMkLkoaQKYp9AElhbhpvxN2MC/IfmQgio9LN31xrN07Uxu5scBJUwxrV+mnOh6UGhzXNKJTpgzf0egbiGgv31oDKdrB6dMzS2R8aZh0Qc7rP9y1s7dtApfdjQw2fPF41hhiRN5Lt8HjUTRKIuaVGYN/hIi2oWAlaTIwSHN8Gn+xSloK6MCQaFBPFFGSnY=
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Low] maple_tree: commit message misstates where non-active state
  reset occurs
--

commit fa43e68b031482a5012276d8812fed3930360a36
Author: Liam R. Howlett (Google) <liam@infradead.org>

maple_tree: validate and rewind active state in mas_empty_area*()

This commit adds mas_empty_area_check() to validate bounds and filter
pre-existing error states, resets non-active or out-of-node maple states
in mas_empty_area() and mas_empty_area_rev(), and adjusts offset
rewinding when searching within a leaf.

> Filter pre-existing errors and reset non-active or out-of-node states in
> mas_empty_area_check(), and rewind to slot 0 or mas_data_end() when moving
> backwards within a leaf.

[Severity: Low]
Does mas_empty_area_check() actually reset non-active or out-of-node
states?

In the diff, mas_empty_area_check() only validates the range bounds and
checks mas_is_err().  The mas_reset() and mas_start() calls for non-active
or out-of-node states live separately in mas_empty_area() and
mas_empty_area_rev().

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261222031645.1213=
43-1-liam@infradead.org?part=3D21

