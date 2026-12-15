Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 59480606A31F
	for <linux-mm@archiver.kernel.org>; Tue, 15 Dec 2026 00:41:15 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=GzQdONjh
Received: by kanga.kvack.org (Postfix)
	id 5CF386B05B6; Mon, 14 Dec 2026 19:41:14 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 5A7AE6B05B7; Mon, 14 Dec 2026 19:41:14 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 4E42C6B05B8; Mon, 14 Dec 2026 19:41:14 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0012.hostedemail.com [216.40.44.12])
	by kanga.kvack.org (Postfix) with ESMTP id 25B236B05B6
	for <linux-mm@kvack.org>; Mon, 14 Dec 2026 19:41:14 -0500 (EST)
Received: from smtpin28.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay03.hostedemail.com (Postfix) with ESMTP id 973A3A05CD
	for <linux-mm@kvack.org>; Tue, 15 Dec 2026 00:41:03 +0000 (UTC)
X-FDA: 85544362806.28.F37D3AB
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
	by imf26.hostedemail.com (Postfix) with ESMTP id F40C614000C
	for <linux-mm@kvack.org>; Tue, 15 Dec 2026 00:41:01 +0000 (UTC)
Authentication-Results: imf26.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=GzQdONjh;
	spf=pass (imf26.hostedemail.com: domain of sashal@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=sashal@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1797295262;
	b=hEm2MkB5nK+9oQnVmaBQI3AYcyE41LvzsslR50pgt9g4qSs/iDviGRcLJiPq8mX+uKWxcj
	udepZdbVYSLICpFUz9fA/Sw+M4w2tURO22il2Fn6HEdVyDyXhpNDv3tR42bHXledZhtESK
	hHThsWptkJOUDCyzcAHn3oqee9AUZps=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1797295262;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=Mvl+LIrIZWol92R7aJH4ytQVabJnrXJ1KiC3DHQ/Vm0=;
	b=exxI7E6ZIRwdw/sST+GCTMMGcBWJsZ2EFwUb+f1OnZ9yQUG0d0ijgYhyFsUVGssBp1CW8J
	t4sh+2YM2bqFk7mmBMyVYt5oir78kqCtmg6UY5rLr/lebLZfi//2OaA4K6ZC6VaiWTrgIc
	GHXLamd4tzMTQoq0c+fjaxmSeCnFl20=
ARC-Authentication-Results: i=1;
	imf26.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=GzQdONjh;
	spf=pass (imf26.hostedemail.com: domain of sashal@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=sashal@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id 8377062195;
	Tue, 15 Dec 2026 00:41:01 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 810141F01570;
	Tue, 15 Dec 2026 00:40:59 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797295261;
	bh=Mvl+LIrIZWol92R7aJH4ytQVabJnrXJ1KiC3DHQ/Vm0=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=GzQdONjhPHGuIMwnqVfslDtTpTjff7J6OfQZJ7wynBeTXk0B2ybP+lHN9mb/rgmFT
	 aRPIPRhaoLt+J+HYphIHny1Djyw5+jjveciOPUjk5DVDuTQUWIaUNLWOuM2Ek60RfX
	 Dflo4ryO/yjks7hedywunge124pD7mMH0MkDwHaIjZAJJW1kaRZokc+QbM/K8CT8Jy
	 nfS2vdUFNbAKJ0fm3DJ45zxnnXITrvbVRZoaKACKFIfep2m/O2cakjYZ0yiK+kgIWQ
	 wjzdrmR2pGYGjKlC+mNTuNu+wi4so9M/CaNqEUnCYe/xAtCxnwlY4H2DCS/3nPFodW
	 UKDJoi0c0ZgQA==
From: Sasha Levin <sashal@kernel.org>
To: Mark Brown <broonie@kernel.org>
Cc: Sasha Levin <sashal@kernel.org>,
	Andrew Morton <akpm@linux-foundation.org>,
	Christian Brauner <brauner@kernel.org>,
	David Hildenbrand <david@kernel.org>,
	Mike Rapoport <rppt@kernel.org>,
	Suren Baghdasaryan <surenb@google.com>,
	Vlastimil Babka <vbabka@kernel.org>,
	Abhishek Bapat <abhishekbapat@google.com>,
	Hao Ge <hao.ge@linux.dev>,
	linux-mm@kvack.org,
	linux-fsdevel@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	linux-next@vger.kernel.org
Subject: Re: linux-next: manual merge of the fs-next tree with the mm tree
Date: Mon, 14 Dec 2026 19:40:57 -0500
Message-ID: <20261215004057.765865-1-sashal@kernel.org>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <ayAFbiq0ReugLA_F@sirena.org.uk>
References: <ayAFbiq0ReugLA_F@sirena.org.uk>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
X-Rspamd-Server: rspam12
X-Rspamd-Queue-Id: F40C614000C
X-Rspam-User:
X-Stat-Signature: wymcbjhhi8mwu3rpbj84u9egsyr8nbjf
X-Spam-Status: No, score=-10.6 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-HE-Tag: 1797295261-956222
X-HE-Meta: U2FsdGVkX19L4JcBiS2y52+WtM/LLYQ5c9pt02ksmU1nuC3409MEtScpxyXz836S39PUXQ5/IhyE3HsPQQxsi5gj1NNHhr2auz4VTV0K0QjTepllrDbMQz/B6yrmgR8LmCJMPEBPefdFSxsj4i2jaJy/LwOApxkwchQY8USTYWbbtWNu08OLgfV1adqcYebmJvHKE9EnoLgFmmzR2LgJzPKVtd4u/QM6jXjr2a0Vr/XzF9YtCh/KGUHhEZrrnPpIj3YCVK5uyy5pdqDSDYqZ/0fN9RlBleC+J4bljHTZWb07vaf37VJ4McTPkdIKhCyVU3tqcVs7GGU7rjzjFNQjFcNKOrrx6TpxDkklnZD0Smy2S7aHLf1v3YcGoQNF5w7CJYA1SXD28zGVRjb4NdmP6m4qRgYeOnoIHprF8Sbeb6HMrI4QX7pr2yyRpuAUe2gdKWwxiGT29NMEGq+eM0vKeUP8EV3n6O7YzMbNGCGrVLFG+eq5LMTCA4R7A4hRHI2LqifwwXlc8rNhU5aGOY1pKUGoWxDjFo0N+XJ4ETVAOpE6mz3y14k6US4W4xx79Vi9Ew7f8k214E6Qqhg2Ai6QmSPUi3J5RWUHWTmaEnsDVdPhdlqvy+XgswJC1tPsuZ4nLVwLP0SmnTsOnS+TyY9NswYVSEtdX5Xj0xP4g8Hohe8DfGjLK5wACyUaXydF+7lRTGannZJdmmw0G656UerKCbCYHg4kBQm139j69rhZ2IgSXC0x25VeFh9LttYQCODla+732cv0FQGEnGADI/sjPsqKU2/Rh867RNmBm9pQjO5c5pdWX0mBMOhS7jwKlNQzG4xvtW1nvRoFB0egS6D/pITRFHRcfDw9TbBXDzZkdch2gyCZoxStj67WEaDHrqnLuxou8/oQiDSuBeGCVKFc+ZkNhMI5FUXVupkh3olqUptzD+t0Xds8gvQz1ECrcgaUfoWfSMTDoij/m7cDn6b
 QqP2gs7F
 vN27oxiwLE3jcdB6YQWPb750UQcMWYBlO6cVnmR3UlVVYEbC7XZ9UdfgS0HmWH205gvKKt5W3KsXg/RlHQ0tGtrOM299arttj39lN4bXwHlYckuKlfBh6aNmePSgKVwWxlx5VWnYlLiXu7PJiUnPUpCMMDUbFn+5gf5QgjrvsyiCLYGYLTo9oUJUany4VGRNuw8hEfxblaCWYqtAgB9k7e9JIQHiN4WtDWzQBH2Y3YXzZd1x3ujjPzCnVCOgGFg+TiMgZaqdSh8hTAIfPBW5vmnFSEQfVlFxBkJz0vBCUjJRygm/001ZXXtkcZNpUJBP50aSkwjzRRK8irgcEzA2bOUhMiEuY8NGWvkgRYXo31GyNPIfjfX58wTdr8unB2I8G4tc5QKo37PPuJqUrS2D7GjmnCES6Nfs5FxnWQSiU9/7SZoxFVKj1lFumjwl6wTxrJGM/kvFonPW2i02DkoGCOcNCQQ==
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Mon, Dec 14, 2026 at 03:04:14PM +0000, Mark Brown wrote:
> + static const struct proc_ioctl_arg allocinfo_ioctl_args[] = {
> + 	PROC_IOCTL_IOC(ALLOCINFO_IOC_CONTENT_ID),
> + 	PROC_IOCTL_IOC(ALLOCINFO_IOC_GET_AT),
> + 	PROC_IOCTL_IOC(ALLOCINFO_IOC_GET_NEXT),
> + };

ALLOCINFO_IOC_TOGGLE_TRACE needs to be in this table as well, the
tracing test in tools/testing/selftests/alloc_tag still fails on
next-20261214 without it. I sent a patch for this yesterday, it applies
to today's tree as is:

https://lore.kernel.org/all/20261213184407.1714862-1-sashal@kernel.org/

-- 
Thanks,
Sasha

