Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id ADFCA606A31A
	for <linux-mm@archiver.kernel.org>; Wed, 23 Dec 2026 16:51:40 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=dtfeEGbR
Received: by kanga.kvack.org (Postfix)
	id C2DC36B05B2; Wed, 23 Dec 2026 11:51:39 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id C055E6B05B3; Wed, 23 Dec 2026 11:51:39 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id B42246B05B4; Wed, 23 Dec 2026 11:51:39 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0017.hostedemail.com [216.40.44.17])
	by kanga.kvack.org (Postfix) with ESMTP id 930DF6B05B2
	for <linux-mm@kvack.org>; Wed, 23 Dec 2026 11:51:39 -0500 (EST)
Received: from smtpin19.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay07.hostedemail.com (Postfix) with ESMTP id 0F3211606EA
	for <linux-mm@kvack.org>; Wed, 23 Dec 2026 16:51:39 +0000 (UTC)
X-FDA: 85575839118.19.33E2AF3
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
	by imf18.hostedemail.com (Postfix) with ESMTP id 3BF981C0018
	for <linux-mm@kvack.org>; Wed, 23 Dec 2026 16:51:37 +0000 (UTC)
Authentication-Results: imf18.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=dtfeEGbR;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf18.hostedemail.com: domain of sashiko-bot@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=sashiko-bot@kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1798044697;
	b=Yf+iFDozrIhidhuBxAwK+J8kbS83Vl2HdELqv1SFdKT4bsb/IfKPZPRL10QhLN6yMOTkOY
	rQx6leSCr1QTi9QakJaSdE559GoAVdILE8oxtqN/7EylXZuUTbDhGMw2dqV3bdAfdO09Ye
	zEOZIK0cbATfE+pW+EpHOqtoZQ2SQ6A=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1798044697;
	h=from:from:sender:reply-to:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=FSwAIZbbf1R+cg5Nup6UZ6PgxSS+qV3iAiapQNMgs0Q=;
	b=e5Hlr9F8xpMqGC+5cNTlQIFtCBvH5tyM5tqyxjBlYS/7tx2rB8HvN9xzZB9iqnKZW/wwRx
	JKkEepxXjbgo2703P7XLroksXvV+F2/vTXy8K4HdlmQCZYvrXxaUUxcwWSCyobADVdb+l1
	YjrjAzZ2yml99v5evWCd+ujFWw0E1z4=
ARC-Authentication-Results: i=1;
	imf18.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=dtfeEGbR;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf18.hostedemail.com: domain of sashiko-bot@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=sashiko-bot@kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 60B36442BC;
	Wed, 23 Dec 2026 16:51:36 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 06F3B1F000DA;
	Wed, 23 Dec 2026 16:51:35 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798044696;
	bh=FSwAIZbbf1R+cg5Nup6UZ6PgxSS+qV3iAiapQNMgs0Q=;
	h=From:Subject:Reply-To:To:In-Reply-To:References:Date;
	b=dtfeEGbRZ5ZhYBx9lhFSgvv83TQitdVJ0DoL68FLDB5pMYP86lxrpS2Mj3sm61hvh
	 SjLIq/VBqDvr2KNKAjI6moXyGOgN8pHZkNUAbhcIPRQXu2vjROsTDu4n3nE7sjNBPd
	 ys1gJm/czOurQyXMY6GRIOXLqUgW/Ed3bUSyjiOd47LdpG++xnyKNMGjoLdsv43R/a
	 SiQZFeSwWEUWgBtM/Zl67hfD/9CLGoP/VqV8B4rUp8zAJhp2v/FPRLXj7VkZQrbaOy
	 9odyIQWV4marhd5zuHKU1Y/AfM8VHoSO3pkJB1SDsgdqiwCXFuKsKorIjW4sjYz+Fh
	 DVzzYh6IG0zrg==
Message-ID: <sashiko-outbox-286432@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH] mm/memfd_luo: snapshot the file position only at freeze
 time
Reply-To: sashiko-reviews@lists.linux.dev
To: "Pasha Tatashin" <tatashin@kernel.org>, rppt@kernel.org, akpm@linux-foundation.org, linux-mm@kvack.org, pratyush@kernel.org, liveupdate@lists.linux.dev
In-Reply-To: <20261223153030.2289743-1-tatashin@kernel.org>
References: <20261223153030.2289743-1-tatashin@kernel.org>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Wed, 23 Dec 2026 16:51:35 +0000
X-Rspamd-Server: rspam04
X-Rspam-User:
X-Rspamd-Queue-Id: 3BF981C0018
X-Stat-Signature: 49i3wz68a7atreiutzwko4n7q1riyxfx
X-Spam-Status: No, score=-12.1 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS
	autolearn=ham autolearn_force=no version=4.0.1
X-HE-Tag: 1798044697-700196
X-HE-Meta: U2FsdGVkX190Z7jMJx154r32SHM+V9dn+B5KbC8eQQrBc/XwyVQd6nrtO0JOR/heZEOJhIePXcDZQhkyZMhSY15sXBbUEG4XnduHLCy112lxGeorv9bJ29JBQPVahc+xokhWKAfoYcWOC8+VPoFunLaDdq2IxJJGfF60buHOVptmREPIjkv025bJn+A68rrAA9SevHVj5C3OsUnk92wv5m5+uo7Ttqhlt2ngPmB5Z8tDxRq/oDJTiK9aCGHB5qgXqQGySElA+skvlsHMRAPWPrC1r25+1RHM41YtXHTDv6L0ax2/HCssdDg4fq9Epnl0iXXvrAPd0UdOxQXyNe7Fr9dt/IM5KmFFaeBbNm6m+o7RQPA2/VV45YhQEbruyD6p9Q5J7Q5Fu1vtBYB0M0xSyq3aPJnCM048QKFRvgeykw5zKOfunobz948n+wQHaXRCfXEMWMIc37VlUpyzhNxuBIwBjFB5Ng65hO6QPWutjjCR+4CKQpktifItnBZZ4jk798E3GhAcyi4yQmDN4DQhm4UB0GnhockuHzPgidR8MZAQbL1aIdJ6dooE4GiOD1eK7SAEAdzc4j91XvH6COaaiT5cI7t/EFHVDo26oVYw6sjMcR0qxQEmV35HYcHENEdRaECGgGDeL1Unye+xIdbGDLCo5YiJRRpcw21rw09qORYB6/fZezPdrJ3wsneeaKypVtYnbPpVvTHnjQUCLSJ65OVj3f+V3D6jswlwKdcFV5w0i2gDlwCrBCyXz25PsoeSy1SZf01VWDC1IkgbPOuoL2Qdz0uBalOA2N1JXagoSgvAgbhzeli6XgU75Hk3tQ95ptg6MJ4R6KGSwRQTYZ1NiGdQ6wXfFvgpt9xTd2dRTem5fNfvVALNh2mMnzGzhQbbLGLsgJ0pOFxdfTKxmQwHZSh8I02yow9mwLYTlGqCzBTC/MpxTuBk7xC7HWQegG/HFtPyHZclnwX7aD8qcso
 HTP41Vay
 M2UBy0xoM6+ECdkjjZy5xteHgDbJcMuoMnAZ+O+BK0sWSwPU/y6eh3xi6lepWukkYSRsZldQLzBqkm6XNq84m3IK2/81xJ5JnBhjpW5qMcQypUNw2F5zf65urvbWzLhsMoWyy1IZPZ8xEkYSVzPjm0ySRo7qJYYSqcqQYgJiGw5IGLpzXDQ42XKLTjEmGA8b7IUSv/MIPlwtvGw+eS8UQQufORo//SOBAPeyuMOPEaiIdOsqJV/ORWGdC9BTZiCnCaPrYXJWWoItjlyKLN0V4FCFtSxhse08PMmuiilmY1RkuZaO23E7dOb9Yr7aQSSoGSjoyohC3R3gcVklq+vClwEYqvUPPD0zuenbcBUMtl1XavH7DpLVvGhhVYQGKbL+XSy1+04mfqYYsNPLUsTUQ2RLuAY/Ip7P4xSK06o4dk0AQJsoldZt8AopTII0Up09UJKid/0JEs9RMrbQBm5IA+w1fIvHP3dYueWMPAFCgd5eB5LSj8+w9iMYU1bS4TW8rAsf8WHdUl2FhkMIZ0zcqkHTORYooFh0gBj0vO+wupl3Z1ejWf0+VvBuAuYo1+D4qmZF+ymwo+6gudCIJGRPuvj9rYNYlOwoNWapRP0PWAIzTxlQFBJhmRLDdkBRCudLk7h09tERl9V70CyqzKbmfJg/1lOgYyl3kWpbcheyvzd8O/ZfBEbguSfIGLLdZqCHFwCWAn9K29J6BZxjtVTk0ci/L2BOi8PQo6QOd0z+7VrorMVuwT6iGLjEZok6i66td8tfiTBPjjZ7Wi4pVXGYNprFTtinwIJt/qAMUgcph4eW8qmnBjWtRvY4YfA7QRjhziOwF
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Low] mm/memfd_luo: missing Fixes trailer for f_pos data race fix
--

commit 7c995e082fa1c74862a26802cda4ad948fc069a8
Author: Pasha Tatashin <tatashin@kernel.org>

> mm/memfd_luo: snapshot the file position only at freeze time
>
> Sashiko flagged an unlocked read of f_pos in memfd_luo_preserve().
> KCSAN confirmed races with concurrent lseek() in both
> memfd_luo_preserve() and memfd_luo_freeze().
>
> Drop the redundant snapshot in memfd_luo_preserve(), since
> memfd_luo_freeze() always saves the position before handover.
>
> Userspace can still access the memfd during freeze. Taking f_pos_lock
> would not exclude all position updates, as sendfile(), splice() and
> copy_file_range() can update f_pos without taking that lock. Waiting
> for the lock could also stall kexec behind an ongoing I/O operation.
>
> Use data_race(READ_ONCE()) to take a best-effort snapshot without
> blocking or failing the update. Userspace must quiesce operations
> that change the file position before freeze if it needs an exact
> offset.
>
> Signed-off-by: Pasha Tatashin <tatashin@kernel.org>

[Severity: Low]
This fixes KCSAN-confirmed f_pos data races originally introduced when
memfd preservation was added.  Should this include:

  Fixes: b3749f174d68 ("mm: memfd_luo: allow preserving memfd")

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261223153030.2289=
743-1-tatashin@kernel.org?part=3D1

