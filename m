Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id C81AD606A32D
	for <linux-mm@archiver.kernel.org>; Wed,  9 Dec 2026 17:12:21 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=llilRp3Y
Received: by kanga.kvack.org (Postfix)
	id E23816B05BB; Wed,  9 Dec 2026 12:12:19 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id DD3D36B05BD; Wed,  9 Dec 2026 12:12:19 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id D10BB6B05BE; Wed,  9 Dec 2026 12:12:19 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0017.hostedemail.com [216.40.44.17])
	by kanga.kvack.org (Postfix) with ESMTP id 70C1C6B05BB
	for <linux-mm@kvack.org>; Wed,  9 Dec 2026 12:12:19 -0500 (EST)
Received: from smtpin21.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay01.hostedemail.com (Postfix) with ESMTP id 9C7961C3C80
	for <linux-mm@kvack.org>; Wed,  9 Dec 2026 17:12:18 +0000 (UTC)
X-FDA: 85525087956.21.A39AF50
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
	by imf13.hostedemail.com (Postfix) with ESMTP id 121EB20013
	for <linux-mm@kvack.org>; Wed,  9 Dec 2026 17:12:16 +0000 (UTC)
Authentication-Results: imf13.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=llilRp3Y;
	spf=pass (imf13.hostedemail.com: domain of brauner@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=brauner@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796836337;
	b=zg2yCO2M+XBmyFny4ipziLGDxKfh3MUV/RKVg5wFzkqi0gZzya1P+kRJPCUQkNEVeANoEv
	nIoDFaQrr0aQ/1X6EX2KHUaHnYlMRYRWT93/XNdxRqjBLF/0FTZOqIiHkwn6JZmULpcF6+
	SPT4NXBdSLsQQbd2ue64/hvMIS8HTPQ=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796836337;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=4ggK5fK9rRUv6NVHfJI4YDqkmD67QLnkVjvzPvCpFww=;
	b=3ZC+i7E3P09qPjfi3Rf9krj4Alka7wsXafpvUy4sBrg7wTRlNk7/mVa/ZmiIamWk0FG2zD
	BZSlKq3uBQo75cbQrZ8ThQzc+cQNQyoIIzac6kGVlPjsgs58H0s9ZSeqGft6iHnnrbkQVr
	JlHLTlr3HIK742AIeMUL6zq8YBtzPPA=
ARC-Authentication-Results: i=1;
	imf13.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=llilRp3Y;
	spf=pass (imf13.hostedemail.com: domain of brauner@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=brauner@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 61F8044806;
	Wed,  9 Dec 2026 17:12:16 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 6FC721F00A04;
	Wed,  9 Dec 2026 17:12:13 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796836336;
	bh=4ggK5fK9rRUv6NVHfJI4YDqkmD67QLnkVjvzPvCpFww=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=llilRp3YusTqVvYumHBAfnr8w0Mh4PzEhHNKQgxcihF4gBVkeTTp6H39Aa92hMKYc
	 jfVQJ7BZvM7IrHP1E+ApTjGvQWm0go9g/v/1auDeZOQLAGOxE2UojHudvEtbCr4/SI
	 CAMjjDJAlW+lq0m9LXOWirzlY/Tpl6qOwBmzQ6wd2gT1RYJ3i4w4xeXsDdowpU4q/h
	 Qs6fYqb5zuNv1RuTl3VWtq2BndXV357eAYuFgD5s35x1T7bcFh0rgsx9oEqbxmJFHi
	 PtmugPC9UCK93sA1NSgRXwxihDHzpWSmrgBeqDiMFLcArTav9rSjWkHAmj0PmEvugS
	 lcTLeEi21YncA==
Date: Wed, 9 Dec 2026 18:12:11 +0100
From: Christian Brauner <brauner@kernel.org>
To: sashiko-reviews@lists.linux.dev
Cc: Jann Horn <jannh@google.com>, 
	Linus Torvalds <torvalds@linux-foundation.org>, Arnaldo Carvalho de Melo <acme@kernel.org>, 
	linux-perf-users@vger.kernel.org, bpf@vger.kernel.org, selinux@vger.kernel.org, 
	Kees Cook <kees@kernel.org>, linux-mm@kvack.org, linux-security-module@vger.kernel.org, 
	apparmor@lists.ubuntu.com, David Hildenbrand <david@kernel.org>, 
	Peter Zijlstra <peterz@infradead.org>
Subject: Re: [PATCH RFC v3 10/26] lsm: add security_bprm_revalidate_files()
Message-ID: <20261209-ungelegen-umkurven-bonus-cb38a3a98f1f@brauner>
References: <20261209-work-exec-update_lock-v3-0-c581732d7247@kernel.org>
 <20261209-work-exec-update_lock-v3-10-c581732d7247@kernel.org>
 <sashiko-outbox-259013@kernel.org>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline
In-Reply-To: <sashiko-outbox-259013@kernel.org>
X-Rspamd-Server: rspam12
X-Rspamd-Queue-Id: 121EB20013
X-Rspam-User:
X-Stat-Signature: ph5tfp8sgtrk9f5fww1xd5zttmfd1y1e
X-Spam-Status: No, score=-6.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS autolearn=no
	autolearn_force=no version=4.0.1
X-HE-Tag: 1796836336-677146
X-HE-Meta: U2FsdGVkX1+xnq2J+cmOk4Jl+rFj1sqDSQHMNZqIGiTDLw1TDEuTngEx1X9j1XsKhrL+weMWV0gBD6L0TVHM/QUj85t9QW/KVuTBFhU/8DOrV8xZbTjLTpoXiOl8L/swiouB0rNJ+kYRWU2TyDlpTucY2I1UfJruShilfPyzJI9//W/KVZat9qztuvb2kq5CraRrmAd8Th9b1xvKZQvVe3SvnW99m9qFKEQ5LUuIiiP6S5p7QNuVIJ/Fst2ffvkKrFX9vk887iLrJOvKA05PiEcccXdcDREicYGD5cuvl83mZId7Emj9KLenEppdKTP7b6UdGRvfMZNLcZOxZeE26JH4f07Qa275Gn3lC7pUHE4Z/kth7l3UZNAddxxHkZpaDrDmq4DCyymshqrzHeVGoBsZUxeUtXVBKmiY52hz15gMeG/6E261sWqIK5HZVXTJ+IDXaXG/3XJtFLXRZrBhOuBYB6T5d/4xJdnbd6EHRMUcJQDcg8trk1EImUE4DjVavTxciW9JDWztOyZawsKmlbr+2wouQsA3L3APPadGqY9uuQorFoWBorF6xa0hfZ0xxIgqbAXKRE8rLVvOjohihkofk6+ykCTit7a6Cw3nmVmkPamelLZxNFx6+GXh3rqc+rrH2pJBLCEjwiCPux9DoWzbeR9Uk5ookDbjjKAdMpnFDMhLl619FYCBeONyhYQS+/2NEanAV0oD8mUKu5CI6FVlK799E44vdbij707hBW2sVb5VX2Y3xT/ePeSARCKkPKXy9c351weFq7yTPluCl3KNfSBxA1DVANV4kOFenaIpk68Adbk0RbB54sfT2mHjdc2RIfMjMmMlEzFYhbIlvjJ9u5tHxpoWSNAenlkEbLFmCoSNe39PhXs/iat+t05NibU8cwBXb/LBctQto/0kwiZo6VbdbDZR2u9wWDRN7CsoWbk21DUVF7jzeLJ0vJ8lwVaIhOscnCGd0Qw4q7x
 GDmCXMi+
 jxTcVAvi0rlTEbIcgwn+ATDaTHX4IZlRDnOCWyU/d7Lm22mOVdN75iAOL1HKfsGxBuYXt0Fqs4JhiRn1N444OhUVZk6LUC9rAEJ3rYfqJjycjW0JuTN39xO8hL5qMksrndtwB+fvbuz5NCy4Qb8rZjl/akDzwVbwUtqVRzl1mTGiCbUyanjCbkEohF/R9znBszxYo4Etef2Zt/UNUyruzgFcU0zQW4i8TX+cmO1P+0cmBnP0khi/D0gXgM45YYthiYZwdz5d3OXem462lBVsDSvEbxlWJHqHR8/L7H+Yeed0fbjpBUeC3PS7EKlULyfZIA4rT8s785xH7Q4/+8o2IVcgLFAnd4UZeCTVw0ibTA7lerbD2KxfJQyDPXdbCCmYogzuwXchqAGvs4mK4T9QKEL+jOv34vfDXPwHdF5mk34x1+/if7wJ0JpGsKJJ4enVrFYbZsWKhZ3+7RmKEwcy4ZHT1SuMrQwalA3ixWnxMOi2eYLGcNeMfx/KqkioGRn61teg/xdPd/eA2ALXZZyBo1YAbI36U+BZUm9AAVTkeYtaz2eVXkwfEtgCSrCgGAjOQ6F2d6q1gdycj6fQv0TnRXy3tQprabk0o7WdMSvSP7sPrT/CgvMgL8cmECw==
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Wed, Dec 09, 2026 at 03:14:07PM +0000, sashiko-bot@kernel.org wrote:
> [Severity: Low]
> Does the commit message contradict the contract of
> security_bprm_revalidate_files() regarding the controlling terminal?

Fixed.

