Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 6D86D606A322
	for <linux-mm@archiver.kernel.org>; Wed,  2 Dec 2026 18:25:58 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=LFHkcBc/
Received: by kanga.kvack.org (Postfix)
	id 86FA26B05F1; Wed,  2 Dec 2026 13:25:57 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 8201A6B0600; Wed,  2 Dec 2026 13:25:57 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 7366F6B0606; Wed,  2 Dec 2026 13:25:57 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0011.hostedemail.com [216.40.44.11])
	by kanga.kvack.org (Postfix) with ESMTP id E899B6B05F1
	for <linux-mm@kvack.org>; Wed,  2 Dec 2026 13:25:56 -0500 (EST)
Received: from smtpin26.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay04.hostedemail.com (Postfix) with ESMTP id 8C0D31A0328
	for <linux-mm@kvack.org>; Wed,  2 Dec 2026 18:25:56 +0000 (UTC)
X-FDA: 85499871912.26.A58AC2E
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
	by imf15.hostedemail.com (Postfix) with ESMTP id 029AAA0011
	for <linux-mm@kvack.org>; Wed,  2 Dec 2026 18:25:54 +0000 (UTC)
Authentication-Results: imf15.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b="LFHkcBc/";
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf15.hostedemail.com: domain of harry@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=harry@kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796235955;
	b=4w/yWwLReWpodN3oGKz0J1U5/CO5aiJspbsQ0tu16TfgvBCqbMEEJPu6DiO0Bbq0onz4ls
	9OiYZ/RkwdUyj0BASIO6TUzLjRRTwxTsjnGoRwRoChtzfCE37GQKIaXOvznXZSCIYqispx
	qr25DKe2VHYYbz75dGgldlsiEVR+TOI=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796235955;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=P6ibbFPr+LRR4mb6f7WoXbStXNas/GEXNun5muDv+Oo=;
	b=ccC6C/6zi0/M5X+1hw3azf9wZEMBV7gArCNynj1/BbsGXVVbCmJumBWDCrmnSJ2fiN/4w/
	JXk6aEtlFwqiG6PZieCXJpsvouoo1XlyQzEKiVRMg6JNHmWc5GnTdMxZ1KHcIrT9FRGeGa
	afNfHGZMtKFbUPvMEFvZysUAwXAVkWs=
ARC-Authentication-Results: i=1;
	imf15.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b="LFHkcBc/";
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf15.hostedemail.com: domain of harry@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=harry@kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id 6633160137;
	Wed,  2 Dec 2026 18:25:54 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 9CA011F000C1;
	Wed,  2 Dec 2026 18:25:53 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796235954;
	bh=P6ibbFPr+LRR4mb6f7WoXbStXNas/GEXNun5muDv+Oo=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=LFHkcBc/YXIWDSNsNJwM+8OkJsyWDginlMuDqK9rnPtN6mBiJlWRFsNVBmD5cKFTt
	 BaXTrWjD+5VIG4IzUtzyD0GvC7TdY9MhrtSjfJXhGNJVNggd9Vh8tCjsayhFtq3tAC
	 GVQnX9C5S1fyjGD80NILhXqaDjYE+Xs4JCUUYK11m58B8SH97+YCAQDgCrLvHlWa/q
	 0JzQJdnSxiyWQyJhOSNOlxBsgGxkYDXT9Pgvrs94jUAXW8gl56ck5AGS33P4j5vGkq
	 OloMmnsQpOmDHrSADWGWGQNAp9HahCoLqA7E49Kaht67ji2uVQuCyNME0cO1QtjDGn
	 c+Tozlv8R8Onw==
Date: Wed, 2 Dec 2026 18:25:52 +0000
From: Harry Yoo <harry@kernel.org>
To: Xuewen Wang <wangxuewen_ky@163.com>
Cc: vbabka@kernel.org, hao.li@linux.dev, cl@gentwo.org, 
	rientjes@google.com, akpm@linux-foundation.org, david@kernel.org, rppt@kernel.org, 
	mhocko@suse.com, surenb@google.com, sj@kernel.org, linux-mm@kvack.org, 
	linux-kernel@vger.kernel.org, Xuewen Wang <wangxuewen@kylinos.cn>
Subject: Re: [PATCH v1 2/2] tools/mm: slabinfo: preserve the average partial
 object count
Message-ID: <axBiXO9nPgiPMZJ4@thinkstation>
References: <20261118060317.1802620-1-wangxuewen_ky@163.com>
 <20261118060317.1802620-3-wangxuewen_ky@163.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261118060317.1802620-3-wangxuewen_ky@163.com>
X-Stat-Signature: wgsf967mo15c1mzt147msh49wif8dhip
X-Rspamd-Queue-Id: 029AAA0011
X-Rspamd-Server: rspam05
X-Rspam-User:
X-Spam-Status: No, score=-10.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS
	autolearn=ham autolearn_force=no version=4.0.1
X-HE-Tag: 1796235954-956733
X-HE-Meta: U2FsdGVkX1/PwfowtXegW/LpwMC0BrZOBrprCYt9y69q/SdYg1m5CLPBXMfLdFLTwkPrONUv10cF0Zw+06hP8yzDTLiw8hnM0hWkFRqi3F1kmBBkg59a8e1nMcxFBYWdv/mBRa7fe/QRIFTyt75IdMfICXsH3VMi0HvyORdmGq5Q9S0KRDR4XeGu0e//OyB2wNh3DezNiaH9L9sdUR6fxxTIBHFqpTg10Rn5fd5EibS3KEP/X+o/iWpqMYO2gxeiomX5kHQ06zHK8y7x3wrV+QShnNPVakw2CO1gVj9Khq9dGmJkiBCm1HhDBkXOK9M8Cw09xETQlQn/WuwcyDYRbKoeK7oo2OSRjdQ7pcNaq0aB7N7BOVq8KMoIjM5o1xRe66dkzs+jchjFU/yIhYMs9nP4u85N+YEfNNr/pSVoPT31qsau7kqx00UDt0J6t3SzaJlwrICRFOb2QYTAcuoBMc7ZmFYMbV1rjdpstNWwRYiMnKs1GaKS0xMct+2TOAp0J0+tKyRpiHoo2+BS+kAHRXAxsjzVHG7CQFf7WKV7YcXkTcziKMkC+GTST/gWo1K5MiW6BowZdCdyUE10EuF+iCBGPF6UU/GYDr2rfItmbPbfLjHHcqGs6523iZy1/1cVbtUsOoHdQ6V9N3+pHMP0cPnDTWMTVo562ze533O87YTonhIFMtoCryzmC+UboEDJu5ZsDQLtkzECha0lwYfYheWjYlTnDyYYnPLjRShZthfgEOEBGlNGbRD7PQJSPI4Vyy+xywrAOPniQAMGi+yU4qo+kAZMpXhcs7qdAVCheQvAnb6dBKJ/8OpPOHcNcQi29eNJlLYb4c44qCLqCfx5TDqlMTOoTnVUhmdBT076mZPx7SJPsBB/CXLECtDWllkcgiWr5G5Q4qvwTR/OvXSrGl7IkTplD/UTKN+hzgSNStc21NjLX3oYBOBGRw2lGgAD5J4ASpH0omK5KYypmLW
 IVw5Fe/P
 1EMiEqo9bSdrl48GvObJ28QRw3BYFRZGWgBUO7zOYBSBB38V+AkcTGaZaitY6bLHsvwCnHJixprj5EIKXuVkrEE4Etg95WW9f0RYMk/MGHQ7/Dst1G7vadbyrWg26gUVpQ9D9OecqXxRN2j0nJpQlqqi8hW25mBoVAg5c3COxbJwpdWoVt5bseSNJO3j76vBUrJ3nrDWo0YQrGsEiLRDOoRzJo+4hLZwQZ8c4fXyDW7094t24fwNCPusLjtnxYHhCPF+Fb0nmXiywGZ4mqtpW10QeMcC698IVwwnvqo/FKvIw9ku3M8Xg8re0ohkRSfJCVvbVNxxDblpp3SW10SGRv7Zf719Br3YM2fleJVtWrBAVi82lXXII+Ww2xfIjmVZLYPpKfQsbMy0k8NMB6BQzHowAfFQxZbFMKnAvoTk3Rebl66cNdvsV+EcaES16PYoPPI8QOMLoqdiuz7K/11sSerSepHMtqQsWs3gP58a4qq54sCF7DkQ7eY7ueg==
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Wed, Nov 18, 2026 at 02:03:17PM +0800, Xuewen Wang wrote:
> From: Xuewen Wang <wangxuewen@kylinos.cn>
> 
> totals() calculates avg_partobj as total_partobj / used_slabs, but then
> overwrites it with total_partobj * 100 / total_objects. Consequently,
> the PartObjs Average column of -T and -X reports a percentage instead
> of an object count per cache.
> 
> Remove the second assignment. The aggregate partial-object percentage
> is already calculated where it is printed, and avg_ppartobj separately
> holds the average per-cache percentage.
> 
> Fixes: c09d87517298 ("slub: add slabinfo tool")
> Signed-off-by: Xuewen Wang <wangxuewen@kylinos.cn>
> ---

Looks good to me,
Acked-by: Harry Yoo (Meta) <harry@kernel.org>

-- 
Cheers,
Harry / Hyeonggon

