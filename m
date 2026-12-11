Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id E201E606A31A
	for <linux-mm@archiver.kernel.org>; Fri, 11 Dec 2026 02:12:20 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=honor.com header.i=@honor.com header.a=rsa-sha256 header.s=dkim header.b=U+f+gSV/
Received: by kanga.kvack.org (Postfix)
	id DABD26B05B0; Thu, 10 Dec 2026 21:12:19 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id D5CF96B05B1; Thu, 10 Dec 2026 21:12:19 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id C4AC86B05B2; Thu, 10 Dec 2026 21:12:19 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0011.hostedemail.com [216.40.44.11])
	by kanga.kvack.org (Postfix) with ESMTP id 8BCCD6B05B0
	for <linux-mm@kvack.org>; Thu, 10 Dec 2026 21:12:19 -0500 (EST)
Received: from smtpin07.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay05.hostedemail.com (Postfix) with ESMTP id C9770408F7
	for <linux-mm@kvack.org>; Fri, 11 Dec 2026 02:12:18 +0000 (UTC)
X-FDA: 85530077556.07.A266356
Received: from mta21.hihonor.com (mta21.honor.com [81.70.160.142])
	by imf10.hostedemail.com (Postfix) with ESMTP id AC05FC0010
	for <linux-mm@kvack.org>; Fri, 11 Dec 2026 02:12:16 +0000 (UTC)
Authentication-Results: imf10.hostedemail.com;
	dkim=pass header.d=honor.com header.s=dkim header.b="U+f+gSV/";
	dmarc=pass (policy=none) header.from=honor.com;
	spf=pass (imf10.hostedemail.com: domain of wangzicheng@honor.com designates 81.70.160.142 as permitted sender) smtp.mailfrom=wangzicheng@honor.com
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796955137;
	b=ZbyV52xX6l8jpx1j2V0Dbx8YpbnuuMsBi2NY+CzdyJyg5Q6sR/nNuQC/+O1tmiNOuHfeVA
	xS76k2Q6Bif3vF6fJk45zSnR5hPWeMsgbUoWvmQg+tl1yzMRUFSs9PLM+AgGk6Y6SgA26S
	82HkrSOfvQJyK9y47gDznfaTIZJ5GFI=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796955137;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=O2LQ8DDFTVymZtKjTBbnBX9KAOjeD1zT1n/5frOBufs=;
	b=gRDS5hx3RCIU8Y0XulJMQh3pGNmobpmk0B1kR1NtQxkMsLPN5gB/peJR0uh5bfPV+574ji
	MJtwWth3g4hfF/ChgmPmHFGM5QPcRgC3nCNZ6MLZoBWQqSyEhLXq9rBPeNLpP2ddV+hVFY
	YGOPayT4ld854SPUgdtnBAcnYIysniE=
ARC-Authentication-Results: i=1;
	imf10.hostedemail.com;
	dkim=pass header.d=honor.com header.s=dkim header.b="U+f+gSV/";
	dmarc=pass (policy=none) header.from=honor.com;
	spf=pass (imf10.hostedemail.com: domain of wangzicheng@honor.com designates 81.70.160.142 as permitted sender) smtp.mailfrom=wangzicheng@honor.com
dkim-signature: v=1; a=rsa-sha256; d=honor.com; s=dkim;
	c=relaxed/relaxed; q=dns/txt;
	h=To:From;
	bh=O2LQ8DDFTVymZtKjTBbnBX9KAOjeD1zT1n/5frOBufs=;
	b=U+f+gSV/R361g5KpLX7aHFDkvOgDOJXWt49NCNhSNtMRmdNNgRcVnEcWgV7epPxBieUMrY8RC
	rDt5Pz/Crwj+te1uwYmdjsxCT0ND7A8Uaeu34GFTTTYnbKSE5JsbvxBoQBBXbratPd+dtInchSm
	zH1MP++MQoIMdqPAkMXYOKo=
Received: from TW004-1.hihonor.com (unknown [10.77.232.85])
	by mta21.hihonor.com (SkyGuard) with ESMTPS id 4jltPT5PSZzYl2RH;
	Fri, 11 Dec 2026 10:12:13 +0800 (CST)
Received: from TA012-1.hihonor.com (10.77.199.132) by TW004-1.hihonor.com
 (10.77.232.85) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.56; Fri, 11 Dec
 2026 10:12:13 +0800
Received: from honor.com (10.144.5.36) by TA012-1.hihonor.com (10.77.199.132)
 with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.56; Fri, 11 Dec
 2026 10:12:03 +0800
From: Zicheng Wang <wangzicheng@honor.com>
To: Ridong Chen <ridong.chen@linux.dev>
CC: Kairui Song <kasong@tencent.com>, Barry Song <baohua@kernel.org>, "Andrew
 Morton" <akpm@linux-foundation.org>, David Hildenbrand <david@kernel.org>,
	Johannes Weiner <hannes@cmpxchg.org>, Qi Zheng <qi.zheng@linux.dev>, "Shakeel
 Butt" <shakeel.butt@linux.dev>, Axel Rasmussen <axelrasmussen@google.com>,
	Yuanchu Xie <yuanchu@google.com>, Wei Xu <weixugc@google.com>, Baoquan He
	<baoquan.he@linux.dev>, Baolin Wang <baolin.wang@linux.alibaba.com>, Yu Zhao
	<yuzhao@google.com>, <linux-mm@kvack.org>, Ridong Chen
	<chenridong@xiaomi.com>, Ji Zhang <zhangji1@honor.com>, Tao Wang
	<tao.wangtao@honor.com>
Subject: Re: [PATCH v4 2/2] mm/mglru: deactivate anon folios into the oldest
 generation
In-Reply-To: <20261127031110.1034854-3-ridong.chen@linux.dev>
References: <20261127031110.1034854-1-ridong.chen@linux.dev>
 <20261127031110.1034854-2-ridong.chen@linux.dev>
 <20261127031110.1034854-3-ridong.chen@linux.dev>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="us-ascii"
Date: Fri, 11 Dec 2026 10:12:12 +0800
Message-ID: <179695513296.1693072.7105032761120722304@honor.com>
X-ClientProxiedBy: TW003.hihonor.com (10.77.199.161) To TA012-1.hihonor.com
 (10.77.199.132)
X-Rspamd-Server: rspam04
X-Rspam-User:
X-Rspamd-Queue-Id: AC05FC0010
X-Stat-Signature: 15yg8s6bhxbo57q85bom3raagjgn8hnx
X-Spam-Status: No, score=-6.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS autolearn=no
	autolearn_force=no version=4.0.1
X-HE-Tag: 1796955136-162637
X-HE-Meta: U2FsdGVkX1+QARYOGty6+7mFnF6kd37VdGAb70Eb+ycam9Zr5l6K9oE7tXE1/+f7kREdPxooD8z8GmxNcKeQ+JY6oujVQ6Ey9d3/FXdLyVNO3nyd+xgvWovrOaSuPw4DnbtzL/w1dNAG9WED0Sv/7W8OB3kuKAQYg6AxBusvkM/Tp8fjGfr4iNBbSughGwiYmsgkNz5WRs53bLtxfwYzhv8M905aD/8UQHHkJZ9LrFKUpFsdJ7YpgOo0BLL7cJJQEw9WxS7+VvnlsBxEMoCJ5Megcs/vAFo1uljPnvqvJxQChOiazI391nwYwow2opyx19143aI/aVF/CeApJLErVnt+jumU/JdCZ+lC9gC1Gsl1//COQ/LkeGYxEGO74KMOGtoy3E20qYRN8OwLZcIo4U9M5LT/wCNBGkJsCe5dMUlAmloxpbfs7pvczl1+xRjZn8EdAiyj1jSStIY2OHa0jDuyHyHXX6zUFzEY3mW6gxkOrE4zhZuihWuy94wD+LxtsrRGN8g5v2LZ1Zbt7sccAIS1r6xT0lM5IY4KcLRRglfmfJVLNsV5pvfPw6xPITmxCxhwmazpUAhEjo6A5HeEcGm5P0tSwUI03bFeex8S3hNmpZ+SPrNIasKfYCM6CQE+6qanspf8a23wOP4fNgPzdHOy03Xf8HHKDm3kNxsfg3ku6887xE497SYw/b6Pr8Yi73tZkui2j+9HDcepNpta++BPEpgaMO7F6TvanAAVwJtmEmex4DbrpPb/2+F6MFOOfjRBdaHWTKyuUCbsN1xZwpQUV/zXe5SM4SXH/UD3Fl9B32xW5NajPO4fmLy6u4cKVXHCwJLRn4OeEoqJwDbj9NiS6WFrmam4iB0WyvURS3nBwu2MM9eZ4rBqzIX5ViwSrHz36Wa9Your5aL0ys0pIxAhk/MRGeg2Fi2B6AVZPFcKoscTxlcc9rtwbsZWLPfvedI31bThDmndr6wAnZt
 Z5q3gR/3
 eMw0umFtzptXxqNYKzw0wt47astiG078Y1BYeyVEpALxsF4jvJJSoUrL305p2jVEcMmSYsO2YmMMgEItEXNdJJgUeiVkVsrJPKCWDN4FQJjneUDk/DNyCa1RnwtQdSjMRbWUvFeDkl4dmC3vU0G+SWGpxrHyuxLeik9NWxZDFxrAKC70EHyBqKteNyY5HnYwTT3mlGb9uzfjsdY07m9jZK7IBmQyAMoPAU5ksins9R4my+iFp++WdRehxuUxRH63uRG/TSVESRSYDeuCDYNgd4qLuqIY2lOAGJ9mfNKLN29fuuImY+hfOCcVfxHp1IXwvoHw0GrLyp5qWbNj68HbXd6T6vbgUoKrySh42ZePD3rGdvAQpgyZPi+T/xdwUUsjLKkOMkWLuzGLQOtlydl/o+3JsP3tDM2VIefCPLT9lELswYtcSQmA081S4LCbD/ZAgW34XdyMRB2m7mHlxSMww5Pw/Wb/Y96OLaRVsI/omAScVzgbW1kXPDJUr7Jf20nC3bQO7EqKd44v3Xuk=
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi Ridong,

lru_deactivate_file() does the same delete, clear active and reset refs as
lru_deactivate(), but only the add differs now:

  lru_deactivate():      lruvec_add_deactivated_folio()  -> min_seq
  lru_deactivate_file(): lruvec_add_folio()              -> max_seq - 1

lruvec_add_folio() does not cap the generation.  Since
lru_deactivate_file() has just cleared PG_active, lru_gen_folio_seq()
falls into the "PG_reclaim && (dirty || writeback)" branch and returns
max_seq - 1, the second youngest generation, not the oldest one the
comment above the function describes.

That branch needs only PG_reclaim, and an earlier reclaim pass has
already set it.  Clearing PG_active and resetting the refs does not touch
the flag, so the placement is wrong on entry.

There is a comment right above the call:

	/*
	 * Setting the reclaim flag could race with
	 * folio_end_writeback() and confuse readahead.  But the
	 * race window is _really_ small and  it's not a critical
	 * problem.
	 */

That is not what this is about.  That race is PG_reclaim being set after
the add.  Here the flag is already set before, so the placement is wrong
either way.

The fix is one line plus moving lruvec_add_deactivated_folio() above its
first user.  Happy to send a patch if you would like one, or it can be
folded into a v5 if you are preparing one.  Let me know what you prefer.

Thanks,
Zicheng

