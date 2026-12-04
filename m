Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 154A2606A32D
	for <linux-mm@archiver.kernel.org>; Fri,  4 Dec 2026 19:50:14 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Fmp8g1Bf
Received: by kanga.kvack.org (Postfix)
	id 15E2C6B05B1; Fri,  4 Dec 2026 14:50:13 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 10F646B05B4; Fri,  4 Dec 2026 14:50:13 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 025976B05B5; Fri,  4 Dec 2026 14:50:12 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0012.hostedemail.com [216.40.44.12])
	by kanga.kvack.org (Postfix) with ESMTP id 971726B05B1
	for <linux-mm@kvack.org>; Fri,  4 Dec 2026 14:50:12 -0500 (EST)
Received: from smtpin03.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay03.hostedemail.com (Postfix) with ESMTP id E4CA2A05DB
	for <linux-mm@kvack.org>; Fri,  4 Dec 2026 19:50:10 +0000 (UTC)
X-FDA: 85507341780.03.6AD5984
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
	by imf09.hostedemail.com (Postfix) with ESMTP id 549AB14000A
	for <linux-mm@kvack.org>; Fri,  4 Dec 2026 19:50:09 +0000 (UTC)
Authentication-Results: imf09.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=Fmp8g1Bf;
	spf=pass (imf09.hostedemail.com: domain of sashal@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=sashal@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796413809;
	b=zIuZ8lPUewRQhvjxZyDEj4bdlZ07VGgcbDjxXfi684PIwGieeCrEK2mF1jegihhcTIEJgc
	52jlufGSYtproNvBr+ZiVJtErCXMKmE/81EphbNaUqwoYUqZapGCdAhOZ8xUfgCX9/QlKU
	5dRssb/Th1p+DWW1Dol9LL2RVWox1Rk=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796413809;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=MkQRuX/FP5Ur6Ql33J5oR4Q57U1V6LEDH84KxcXATdw=;
	b=AD7JXa6CkVpC2FN0X++UZ5aVqzMq1V4ffDAKFVS4orO0yvKQP+uXSFOLokHtu2qEQghRT6
	3s59J6lmMFSEM2vXPpv7Iz8aL2NLVamYIPUyNyRDPF6n9utc01HaIqwRTcODXPQ4zmvze4
	OyMZvFEmOstweexb0mw8DezKnQo72uU=
ARC-Authentication-Results: i=1;
	imf09.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=Fmp8g1Bf;
	spf=pass (imf09.hostedemail.com: domain of sashal@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=sashal@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id ACA6661225;
	Fri,  4 Dec 2026 19:50:08 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 65EAD1F0093B;
	Fri,  4 Dec 2026 19:50:07 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796413808;
	bh=MkQRuX/FP5Ur6Ql33J5oR4Q57U1V6LEDH84KxcXATdw=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=Fmp8g1BfALg4+7zuh3u+s/G6tB1kL6O17n1RuuPbsBWFeXuSIKiDlINOwE/4OAbkm
	 xWdpwaCX5iBjs0BmUvnaFKJwmChtmZkegUQDicY6vsTX7PrQPldD/VwP+LQeBtcdFU
	 ksleW62sxqrwKwYEMer+ZL5Vv85olDFzBz7+rS9sC8M7ssWsbf3jrSXP4T+UvMMAOl
	 IXPeNdlStmR7qpLLsKFkIa9zOXhxLqEf4MRdl9w7Yc+QYj3bZAk9FhiPdJyZbuBeEL
	 hQsrFikbr2deiAlfFiN9W8cq7vz/F+nmORqSpIETJ6D3Fm/5CVV4w6xNOkKsLFujDP
	 eys1e62A3hs6A==
From: Sasha Levin <sashal@kernel.org>
To: stable@vger.kernel.org
Cc: Sasha Levin <sashal@kernel.org>,
	Alexander Sverdlin <alexander.sverdlin@siemens.com>,
	Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	"David Hildenbrand (Arm)" <david@kernel.org>,
	Li Zhe <lizhe.67@bytedance.com>,
	Andrew Morton <akpm@linux-foundation.org>,
	linux-mm@kvack.org
Subject: Re: [PATCH 6.1.y] mm/mmu_notifier: convert !CONFIG_MMU_NOTIFIER range_init stubs to inline
Date: Fri,  4 Dec 2026 14:49:48 -0500
Message-ID: <2026-12-04-1-daily-reply-0008@kernel.org>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261204131908.1140787-1-alexander.sverdlin@siemens.com>
References: <20261204131908.1140787-1-alexander.sverdlin@siemens.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Rspamd-Server: rspam12
X-Rspamd-Queue-Id: 549AB14000A
X-Rspam-User:
X-Stat-Signature: 4i5knyz79dnztyxdtwnakaswdg8spmud
X-Spam-Status: No, score=-9.2 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-HE-Tag: 1796413809-496782
X-HE-Meta: U2FsdGVkX1+dZutZyLALJ0LPj9rS+FtLH6Mr8HSeOwmPCpEXu8QiCiteXMewavkmgtfWEWRbtJBs56ZHX40WOG/6lJpmc+b0KNXFIRLOi9uo11ceKmbzes3FuUj9n0zxCeNrkMYIwiZj5Sp7IT7Up8NZtR0eGnTYm3rrk0UMvPK92/tyQLbj+bYq+xxJ0aQaBWUM6AOSewAqRl/Q8xk+vWr8mkIuhdwm7opV/Ici+8zrQv3tiR6EEH4U2GgDvnlnvAcDBKL8Fpq0ngdAnMI4Hy03nZsmRuCtS5wFuJHFZAt6hBp9oTwOU/6urSIBv7DyLG7LSmrkqhnx4vzoA6r3ItvAx7fdUuMU/pX42GXo5wvDnRKTHdCOIwkyhvgfv4Amwg/ebBRcILC0j59kLmbaEPfWP9yvZru/L8IWP8Fxl/EMo8vohTLwoSUz9QBzt5n/qVD/QlFyK3NOW7TMyWVPl5U3dXpiSsvpPQGmKgP6fooePbeS+CsMQAYAGUKt2U3elDa2/VkkB3r3daVubFK4twPPzzqbm/HcUS3GqPo1nQAMVbWJSV7cyiP6TDr4n//tXshwsSK2MWYnnS2MzBJRl7BRw5IJSVB7HB/JEXF0yUUyeM3r6V7aCUoIPRCf//z/GYOxY2EFFYAiUioY6dNd46CTh7OWt76IlDXC49S6Ow9C5LJYDB28O2mlNjeW2fPPcfhI/A7he8xs4gN4Gl0qU3RORYn+DDnhxFovGXo+doaq4+bIGARYeXBBAzc2P1l8eSeOoolVSN9XfWNzFlI6K1kkSSR9KipKs4ypIh73isEp+sVcP/+DckJ5B7omkMmz/EoMBHwR31nmiBEeROmvYGpT28aQp0GRq4Nzxb+vAttbBE0xMZ6IvWIRyzQcluzyAMSuaaHI8iUys/2qBhycDgLh31KezTYa9DgrDXAEMM35iPr03dX+c4bBora9lrrWMBHaRRyY/yTIb+6PB6V
 UNYYmCc1
 x7tV1wWLCCDwxZV3aknNLXPH3GElNKS+LxpDtTKw9op4RNhWBeSgMSfatmGtt+upuh3Q/bcQZ/JZqlm5xhbLTjP+hczqvhBc2zRpX1stsN45tRDNUa9LfBk1mauYgz74ZV+0lSe2ZQ/HaThmSVosDd1XRd2M6gbyhohtzyxHiA5G6RTk7KZWKsNrygg9R06zaN3z/6fARGxbRviblxiYLkp19RxXT8Ec7eLXEleRtA+nPbItwmiBkDtfnhn/O3u+RNsbDLU4HgPRQSkeK83WNTlScqTlP1xCoqqm1liSMCcSP5gA9k98LNwg+jI20Sis6OLVcGLqfjEGjGCAdLqBksN3uaTxjNHDZVtQQcDSjkTaSO11bbs+6FWe00gzqYRWHxBrNJjA6JPlT+i7lKZ2HNLfo7Dzzmi+ERpqgstLkYrT5Sr1jcdymoH15vns2N2lSeT67wmAVGtcTYROuFO7qWKrpGQQfK0T7t1XwMo5pgcwbwPbaZoLWeCvMJLg28NeajmPZB9XG0NzEmbA=
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

> This is a stable-only fix for a 6.1.y build failure, mainline is not
> affected.

Queued for 6.1, thanks.

-- 
Thanks,
Sasha

