Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id C503C606A6A1
	for <linux-mm@archiver.kernel.org>; Fri, 18 Dec 2026 12:53:28 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=GcHY44so
Received: by kanga.kvack.org (Postfix)
	id 7D8CE6B05CF; Fri, 18 Dec 2026 07:53:27 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 78A166B05D2; Fri, 18 Dec 2026 07:53:27 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 69F516B05D4; Fri, 18 Dec 2026 07:53:27 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0012.hostedemail.com [216.40.44.12])
	by kanga.kvack.org (Postfix) with ESMTP id E6CE36B05CF
	for <linux-mm@kvack.org>; Fri, 18 Dec 2026 07:53:26 -0500 (EST)
Received: from smtpin19.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay03.hostedemail.com (Postfix) with ESMTP id 6E922A074A
	for <linux-mm@kvack.org>; Fri, 18 Dec 2026 12:53:26 +0000 (UTC)
X-FDA: 85557094812.19.6CC90F7
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
	by imf26.hostedemail.com (Postfix) with ESMTP id CC31714000F
	for <linux-mm@kvack.org>; Fri, 18 Dec 2026 12:53:24 +0000 (UTC)
Authentication-Results: imf26.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=GcHY44so;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf26.hostedemail.com: domain of sashal@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=sashal@kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1797598404;
	b=VmWJZBWf5Zx19uIe1GlcPRU83QXklms/tYF6l5zuBDOWux5Kz3RMxLNq92BlRTPGTEOhD/
	OarKxzsYp3G4dKzdY4VcqMQrYK5UbfDt/S7Ig8XpR8FvEInwzo7JYu6jpMYOjiXkfTKS4P
	/QMuwSqRfcuEggsl2eDEokj5BDgr2PI=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1797598404;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=ryWlpdTNfJSRtxPqlS4SYjeV43VatPtOj590QH0tKNo=;
	b=P/DSXk4nWbhSusiccCj0Xxk+i5SkU8j5ZCDHNPWGgCpzffyRCONbYWpmrdoCNcF6TvE6As
	nO1xk7ym7t5q9N1/9EOI0+17WMP/z8hsPlHIX7ddoaemCGjaqRG03DoqRF7cbljK//yR+I
	1VkJs6antsLjdYYlrZTx8r12iAy1f1Q=
ARC-Authentication-Results: i=1;
	imf26.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=GcHY44so;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf26.hostedemail.com: domain of sashal@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=sashal@kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 38BDF41F2E;
	Fri, 18 Dec 2026 12:53:23 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 5283E1F000DA;
	Fri, 18 Dec 2026 12:53:22 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797598403;
	bh=ryWlpdTNfJSRtxPqlS4SYjeV43VatPtOj590QH0tKNo=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=GcHY44soT2N710iLoC0+93I6BMmrv9ZlXr6SnEUSc26Ab/ycCH6y7dPGQALCcEqfO
	 XIUMN8uxnQ3lXqeutbtY+A2tCp79k5m49f9cO4MVjMHT94VWhyLte0qbt7OJvNLprf
	 Itrd3Jmnd4BeR04ZJpzGAyfXFuwzBGcPlR94iGahzfGwe1Lb2a/Inra5xrStw7DxwW
	 BwFOK3XKKTxA3E8qPCjAXiv3xco73O4G4v2acYhFRLvPVv4ypeFyGWtlyZFGbdyh9r
	 qXggjkev4SNgG8VN6rnI9gpbRFruwOKe5DH4grLlK3kALJ74IEWF4znVcZGGGSfQsa
	 g11X09wVR6Tkg==
From: Sasha Levin <sashal@kernel.org>
To: stable@vger.kernel.org
Cc: Sasha Levin <sashal@kernel.org>,
	SJ Park <sj@kernel.org>,
	Andrew Morton <akpm@linux-foundation.org>,
	damon@lists.linux.dev,
	linux-kernel@vger.kernel.org,
	linux-mm@kvack.org
Subject: Re: [PATCH 6.18.y] mm/damon/core: do not update stat for core filter rejecting region
Date: Fri, 18 Dec 2026 07:52:38 -0500
Message-ID: <2026-12-17-1-daily-reply-0020@kernel.org>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261216150457.96628-1-sj@kernel.org>
References: <20261216150457.96628-1-sj@kernel.org>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Rspamd-Server: rspam04
X-Rspam-User:
X-Rspamd-Queue-Id: CC31714000F
X-Stat-Signature: 7qxf3rk4486ujgogd7hurmoxktrkw8m6
X-Spam-Status: No, score=-10.0 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-HE-Tag: 1797598404-766458
X-HE-Meta: U2FsdGVkX19PLFsatDuqoN5QFCWEEL8Gj6rAkt8sCXP+Mf/jitSdDb6XLeCD1G4/YCZY2aeaOHrDoEVcHlbT0vnuNmDexMmWR1xuC8S4AESzEDx/GPqIvhBkgCZ9TtSQbUtDJId0Mv/Cl8IPUyG/s4AIp419GqCajVL4bOb4q/oD2WBwf3B3X3G1/jpXlRqppKqfwxz5Ew5HbKAv8LiwjzLdUkiUegwOdI62TlNDCw5ZT1EaPDTyj0snbUyDpgIfJh8pUYcWilzkSretp6QqbOxJBEKbl11hzJAbD8jlGcAvcPxOexR6nBZiJrwIyt8A/uLmKf6b4iK0Lf7fqToCP+mv8qh5viHlxs1h6giCg2DnoitzuDn37m3hh1IAuII8j9lutwqrSvzexJjkBm6KbtQQ/88cRbqvV36G5xF+enXGFVqvAEKw1ayHOHNeASX48700GZcTQuQK6rCY1xYOmKDOJ8EYilNamGpsPQfcWb392ZwE9k7k84GnjE5g74+JeE5WTnn14VZuT1bCbNravaYnveWSNteE6SAOadn8qNNu1pFkYvJV2n0jQ9fliKzg8/cybKnb0ts17cHhxP7UOdeg5h1Iy2waXXqsqqfyaUjrVh8lwO2NnjwP2tIrP3cm5UpGwwYcwtXgpWLwzTBiBfkZ7qF7hSoGjDp0DoBwQ/qn8xjoZaQ9seHRrBB6YQK9G/sGFbUAAh/aNqLXrzE+CDNIAvjQVrgTl1Kl5laEl0/94AWasAwbCUB98ksQUazCAc1gqRHwVhWN74UWRmauY6PCacLwEQxkGik3/Rhfb6nf5Zbw3a3b5yPtTuw+ZJQ/Vpyg74QOrz9hLkM1b+JcFbVLxV37BZctHddKoCvB5qpDqbYSlxpMZ3BJWzxCp9tFzQjx+9P9zjqB74wIb25K0ELJFezu5ytMKeh2A305LkoxLohlQx6tn87KRc/r0Hhl9pnV/54mXGyPbCfD6lL
 u0KVkJba
 rO3Ah2D0KObd2og0/UQLOnSJyoYTpzZ4nmuttw0M2kYVAH2fUfgWB4JvGpjl6Sirq9rOqaFj4WIx1Q3tEeexyXc5Qv2jcDSJMmOXxT21XqdcgReCopk1atFeFySBZ2CH8kqE+3w8w3fvx8e19bTSsQ7gvh7b2aayOXCRavpr89n3teCNRQoO8syOSNeJAzoIJG93+3Pb2NjHrAJw2zPShRdmMnih2GknyIjbgZNXteqVAwnzqWua74HFuXYPY1YfZ4D6PNVyq8AFC3tTrITcotbJ2S+grF+nzMHh9c94Us+Ge9a8xml8JbsC0TDwqMzNrCrbMC3fOiZ/+9bKX1+qcPxWxDIFwJXtgfjhPAeV82KttUcpqOpoEYYiYWjn+wLeaH9bZwSbz2Hr6WB1z6X3SsgGyHwWDWix7DitoYIugFITw9XHWH4WO4p4K3Q==
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

> [PATCH 6.18.y] mm/damon/core: do not update stat for core filter rejecting region

Queued for 6.18, thanks. I added the upstream commit line; the mail only
carries the cherry-pick line.

-- 
Thanks,
Sasha

