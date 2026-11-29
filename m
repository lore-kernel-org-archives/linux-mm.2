Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id F254F606A31C
	for <linux-mm@archiver.kernel.org>; Sun, 29 Nov 2026 00:28:39 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=iyb3GdMH
Received: by kanga.kvack.org (Postfix)
	id 2175D6B05B3; Sat, 28 Nov 2026 19:28:39 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 1A03E6B05B4; Sat, 28 Nov 2026 19:28:39 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 0B69E6B05B5; Sat, 28 Nov 2026 19:28:39 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0015.hostedemail.com [216.40.44.15])
	by kanga.kvack.org (Postfix) with ESMTP id DE76E6B05B3
	for <linux-mm@kvack.org>; Sat, 28 Nov 2026 19:28:38 -0500 (EST)
Received: from smtpin16.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay02.hostedemail.com (Postfix) with ESMTP id 70E391207A1
	for <linux-mm@kvack.org>; Sun, 29 Nov 2026 00:28:38 +0000 (UTC)
X-FDA: 85486270716.16.79B488D
Received: from mta0.migadu.com (out-44.mta0.migadu.com [91.218.175.44])
	by imf26.hostedemail.com (Postfix) with ESMTP id BF7CA140003
	for <linux-mm@kvack.org>; Sun, 29 Nov 2026 00:28:34 +0000 (UTC)
Authentication-Results: imf26.hostedemail.com;
	dkim=pass header.d=linux.dev header.s=key1 header.b=iyb3GdMH;
	dmarc=pass (policy=none) header.from=linux.dev;
	spf=pass (imf26.hostedemail.com: domain of enze.li@linux.dev designates 91.218.175.44 as permitted sender) smtp.mailfrom=enze.li@linux.dev
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1795912116;
	b=AnUJ7kxZRRvWz51KexKHKohfC7kqaiaad916BTSPaRda18alhSjcY2iZL5m2Mqh2ujUL3C
	LiOr5Ntwd033xiG+GxgyEtxFQrYjZMmHXzqAuZLow37dBdkDwDcBZeE+6WzvY4DPCfJBkZ
	Jz2hmELeayzYgLy1Xyt0trhYsLXQMiI=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1795912116;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=FY48IAG6C+p0TcRccB9gpejjYeZnPv5m9YGKInTGw+s=;
	b=DGUkuEVmChHYATeCIekUxeYkUrB0Wu4OYGNR8JNP7hbfVXKKSZS06LtO5AgYRu2hK12HPZ
	GRRZyS5uCfJcMMZcEHsqezDb4oqsKoiOOvPXBsTaAa8ofSZf7+n6MqILJaYkKmgp7M8yZW
	QUnEvezL1bYYniO03qZ3m2myK5eTnjI=
ARC-Authentication-Results: i=1;
	imf26.hostedemail.com;
	dkim=pass header.d=linux.dev header.s=key1 header.b=iyb3GdMH;
	dmarc=pass (policy=none) header.from=linux.dev;
	spf=pass (imf26.hostedemail.com: domain of enze.li@linux.dev designates 91.218.175.44 as permitted sender) smtp.mailfrom=enze.li@linux.dev
X-Envelope-To: linux-mm@kvack.org
DKIM-Signature: a=rsa-sha256; bh=PGpNgGWNSY7fb1Gz7j7odtGi4Ri5N92Z8X5NoPmd7ow=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1795912113; v=1; x=1796516913;
 b=iyb3GdMHJTBSg+8FIo1L1ml3938zDWhLfLa5P4Og9azGJp+F1PFy9hTOywd8KbDXIqHewyKZ
 ocxltWulDunDVRqXCkkKJBKKO2WcTLNNoUQK7GcEnJQ2W4vTJaVzcT4g54+Kj/Y/v2+4uvPV62w
 uFAq/2v5fvMZWCmidM5PyAGA=
X-Envelope-To: linux-mm@kvack.org
Received: by smtp.migadu.com with ESMTPS id 06d8cf640bae2878;
	Sun, 29 Nov 2026 00:28:33 +0000
X-Mizu-Trace-ID: 06d8cf640bae2878
X-Migadu-Flow: FLOW_OUT
Message-ID: <6ba8e16a-36be-49b5-bcce-9136aa22f504@linux.dev>
Date: Sun, 29 Nov 2026 08:28:26 +0800
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [RFC PATCH 1/2] mm/damon/Kconfig: update for features other than
 access monitoring
To: SJ Park <sj@kernel.org>
Cc: Andrew Morton <akpm@linux-foundation.org>, damon@lists.linux.dev,
 linux-mm@kvack.org
References: <20261128230153.590355-1-sj@kernel.org>
 <20261128230153.590355-2-sj@kernel.org>
Content-Language: en-US
From: Enze Li <enze.li@linux.dev>
In-Reply-To: <20261128230153.590355-2-sj@kernel.org>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Rspam-User:
X-Rspamd-Server: rspam11
X-Rspamd-Queue-Id: BF7CA140003
X-Stat-Signature: 1q6y5wcua8qs6aghost6uy5gu9c6bq83
X-Spam-Status: No, score=-12.3 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,
	USER_AGENT_SANE_1 autolearn=ham autolearn_force=no version=4.0.1
X-HE-Tag: 1795912114-602859
X-HE-Meta: U2FsdGVkX18uFwH/p917TNmRJzz2tyijrknAKY0INDHDfx5RxBIlmDBn9eZR72HEiKI1hBVvA72f6mzvBgt2rQzxU93+MZbLdrj8M6vztp8oDocmSMtYV9pG+oGviUvzy8/pnAXZDFmYx2rFwsBjWlWeuTtlbB+U3swnjR3/2kWOyruKQyqHnjGLNjnB9S7sTsDKNKWDpTaP2bjTHm5fBdJs6NLG3AIE0rlm6U0nvHDDlepfDdhjjzg3nXK6rTimTmsFuJ0ZP0rLypzWNuzxoJ1eLybQj8YzRL7sB3BSdORr6QkoSF950uwfbUG5w4e1AJ1UXfnsAciRXb3h+Uy7jqgl5WvorEdpLs9QVDsJq3f8WRPaiGVxvzaANlPzU+ndos3HLQbwpv9wY+v+mNH5ZLKYrp+21pcpVFBDK3xzY71e1g9el9vYqiCWcj35BPN4GPFzuXmiFd2a7WoRp+U8RDwDrpvhvTXOxG+66+Tq8xSNoLpzVCIY4mLbgTV9QwlQMSc57SbD2Bczx90iMP84Q48L7kW/YQzmEriUqAKTEKPCJdQUC5StXk0jvJuTMLhHubqvsCOnb3pv0vTw7u877u5L0BCPitzpziTvsXBftnhDnbqGnQrEmqYXn76/nPyisqSEjeb2CqNh/zH9m6M9fyrV/8UCWNqhnLDDxgKhHNPXFDEYQS/lulKr9LliavlN3HyNOs34zBfN6Y6ti8BL01zCO73sQStn7xpayxx9memJ1fmMl6MVrsc0JGq8o1dUQGF1rfwWoASaUD7EOXlosTUv6mhtqvcrrFfl6HTx40uilN0ARTHV+1mB4GrEpSrM1gJeFAbBeThsWDjl+gZ3moFpAg2cXVPgRS0U8ZIGQCpmM0gHf03dPZUDB0Not31/jLty0thTwVSnD893ErKbn81MhTqmoGhc+KqYHZTNeg9t+KPYwfS6x/1jpIogj2VLwn1n4MD8X3aIRSvTUax
 fDLdORxf
 tyLp4jJur6glSfT6Mwz4f8La7exjyLfj0dv0fhvuWvRCGxrhkJ/IOCXk0v1pZKUFusJPnjGz72V7x1pyJva9dWI2uY+ruEW9pS2+q9V4/oiOvaUa4zgxLzXOv9OVADh5Kld+/Rj03EgzbEjn2eIVgsoWVy8cVSp/dqj2DyUCIBsVbxE3kwrAx+oYIFu4flyxXOmU9rGj1SxbRnOxJngWjTSy5skmumJX2Fqv78p2heijA9ylZvuT238mVNeunUHKCKd5A3QYUxa4SXAMv7lFRNE67hqkgU7DmhzaB2T3tEzfOnnwZ5kNzq64GozjWMLah+GNJHa1E+46sin+5k2P66gZq/QQa0DvsxGsKx4jT0OVfHixanMV/wE0ixfzg71DakO+VN829e6UOny4d6ocBl/H78+nfaQlIDl0IYG45HYUZO9iRl1pasow4fip5PkaIm7sRdMIMsCOAYicsfDVuk8olTu1FtnQ2tTWpReqebnv5rQgTdhAbWmdqE6rPsgdUhywJFqxqAl6Ut8dMG/jNueTITsW4vxlE0t6b
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 2026/11/29 07:01, SJ Park wrote:
> DAMON was initially introduced as a data access monitoring tool.  It has
> been extended for access-aware system operations with DAMOS.  Recently
> it has further extended for general data attributes monitoring and
> attributes aware operations.  The Kconfig documentation is still
> introducing DAMON as a data access monitoring framework.  Update the
> documentation.
> 
> Signed-off-by: SJ Park <sj@kernel.org>

LGTM, thanks!

Reviewed-by: Enze Li <lienze@kylinos.cn>

Thanks,
Enze

