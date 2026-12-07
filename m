Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id C5761606A32F
	for <linux-mm@archiver.kernel.org>; Mon,  7 Dec 2026 19:22:29 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ZAb3hjwp
Received: by kanga.kvack.org (Postfix)
	id B34B26B05B4; Mon,  7 Dec 2026 14:22:28 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id AE5056B05B7; Mon,  7 Dec 2026 14:22:28 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 9FADD6B05B8; Mon,  7 Dec 2026 14:22:28 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0010.hostedemail.com [216.40.44.10])
	by kanga.kvack.org (Postfix) with ESMTP id 7BF066B05B4
	for <linux-mm@kvack.org>; Mon,  7 Dec 2026 14:22:28 -0500 (EST)
Received: from smtpin07.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay10.hostedemail.com (Postfix) with ESMTP id F35D1C0AAD
	for <linux-mm@kvack.org>; Mon,  7 Dec 2026 19:22:27 +0000 (UTC)
X-FDA: 85518158334.07.8E801A4
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
	by imf12.hostedemail.com (Postfix) with ESMTP id 5031040010
	for <linux-mm@kvack.org>; Mon,  7 Dec 2026 19:22:26 +0000 (UTC)
Authentication-Results: imf12.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=ZAb3hjwp;
	spf=pass (imf12.hostedemail.com: domain of yosry@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=yosry@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796671346;
	b=KQYOblrkctMf5HOcVKbvXfD7jXOxYmrs4KMWpLK/vZM6m3RTMSCZEQ6Ip7I3wfE1SvIkpw
	grlTOSavDBknzArIZLxVhHKdOI7/zr5dQfO/iOjOmUNSa/LDhq6EN6q0egHlyeYSvC9fMt
	Acvr2XZX/zAMGRPIW8vOSsXUmnbVy0w=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796671346;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=TGr33C/AV+LnrM1SkgX1d+JfS69ue/wNSLIGEPR8mak=;
	b=IK2T848HINBscPdI4lk+OgEzX4wKHqmRx6FpNaDONzX+MNSmHQ3B2I42wM+PuOiFthZ91w
	VmEEEelToF1se5mFBUT9ANTO/H2oCjI3HnOi21Us27GRZHtjZ36BCWXQItPFVCik09pJP8
	hFaW7jpmKGy5+nW2NHCNhKlSZBqwbbY=
ARC-Authentication-Results: i=1;
	imf12.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=ZAb3hjwp;
	spf=pass (imf12.hostedemail.com: domain of yosry@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=yosry@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id D087160122;
	Mon,  7 Dec 2026 19:22:25 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 120301F00936;
	Mon,  7 Dec 2026 19:22:25 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796671345;
	bh=TGr33C/AV+LnrM1SkgX1d+JfS69ue/wNSLIGEPR8mak=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=ZAb3hjwpAyOPURrsvx5T8ccAe1M6T7bpBVDyzviIeO2qyaRANxrTfanyiEQr5oPyP
	 bf95BAqSXoDquaGKIPKxth25AOB6l+d8QBmtvCDrWASmk6TViZ7HUHbqpWu+lzPzTS
	 yI1vruV0IjFfgRg64P2wkXA4EFlCxW7FnMIxb8kv0tuD5zONg/JkwlgVbfNJRMzR2k
	 IUuEQ58IKRwOOmHJp2sR9s12H+kUW48BKHV7TXLol4RMyjAAPWJ5fTHsKcTUzzhoVJ
	 Hnl9mRCVRrk+ieaDxJjXmCf4QRZG+UdHVd1GEcQh8XzU1JuOUPrMzcSt727xFzVMM5
	 ipzErbI63CQ9Q==
Date: Mon, 7 Dec 2026 19:22:23 +0000
From: Yosry Ahmed <yosry@kernel.org>
To: "Kanchana P. Sridhar" <kanchanapsridhar2026@gmail.com>
Cc: hannes@cmpxchg.org, nphamcs@gmail.com, chengming.zhou@linux.dev, 
	akpm@linux-foundation.org, linux-mm@kvack.org, herbert@gondor.apana.org.au, 
	davem@davemloft.net, linux-crypto@vger.kernel.org, linux-kernel@vger.kernel.org, 
	rientjes@google.com, willy@infradead.org, senozhatsky@chromium.org
Subject: Re: [PATCH v5 8/9] mm: zswap: Refactor and optimize
 zswap_store_pages() batch operations.
Message-ID: <axcHGVsHU-iawF6f@google.com>
References: <20261201053711.8090-1-kanchanapsridhar2026@gmail.com>
 <20261201053711.8090-9-kanchanapsridhar2026@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261201053711.8090-9-kanchanapsridhar2026@gmail.com>
X-Rspam-User:
X-Rspamd-Server: rspam06
X-Rspamd-Queue-Id: 5031040010
X-Stat-Signature: uf7d5otu7979qg5x76chigx48poaouwo
X-Spam-Status: No, score=-6.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS autolearn=no
	autolearn_force=no version=4.0.1
X-HE-Tag: 1796671346-810373
X-HE-Meta: U2FsdGVkX1+WjQSi5lE1saMUuZ0RCV4tL5pTZKz02DU4O2M7FjydOCxJSoPhgOnUieoevlWMekJEQO1KwTvK5ZlcwY91ye7kUCRDeDiOHHCPeKTWLT0ngsuJl34uF+2Lc2pTptxtgJuHOv/IFYy8zCwkhB3Sfo6hXGNXdV/423hZHXIqW6qDaiUdNfeB2SxUDFQkkn1TW+n1bmjhMYobPuhxKMkNpgXtNDaQjMx0rVzQpu7q1tjzGY+qfPLKCrmk+gToAjFI/84erAFB3GRdY8oK4LvbDVtW8ym1DRjWdfoDBa/4Yfx/7g41u56Q4hyCvFnhdc8yfwuK2RFlZJSSgB72pPql4gt9AzGs4EDkWoBmWdCf9FBIs7ehLvAB8Qe0kcq5U+XrHipiXEDBU+Y+Y/fdFVI+S+j+OvztEUwdK+yfJONAJyHbjgFVytzsdsbP5hgCcmo2AoVmImr2Rjqab3hTwnCOuIYn9PtdaAprwiZWmGIK4zxAIssQUKxzgNy8c+LpTDPSFUay8la9PNb86r0ar3o+4O1o4ZMUFY9U39X8HftHZRwSLHrWOPKXtMvAytkJbVC3FKe0PfvQJ8Rlij8Yr8VoYLC6hoZvda1ZJgPZyh1AtlDRQAbo6AcTwScHJjF88lphqbrxZCtW0RsvvCwdszcskU5QGSdUM+u2kvUw1C498/i6BkgsDVUpUlqyrmctCY0s8Z4r8iQ3MVAw9OqrMAsCCREWph1r3BpBMezg8aLVS+neldqhYoMSNq42I9/mNWR2x+R8FfykF9h0P0Tg5yMG/uPYOahqC5IGgD/x840YEtoTDlMekiud4wqWGlqv7yTJL0YFkiFnBgELuC0uNE8EkbKqoDAJ8LucQXmYvB1fQDl0GW3UuPRzQR9xwpJEpWHmrNlQ1Q+vn9e/cVu9onZoQ87w+ZMJ7i4C1dSXks1hsN2nEbHDx8Rg5SWWcing1ZrjGO6wp8sHAQs
 6DH2ahqb
 LQ8VH8fKtY7hhVp9gsKVtJFPcBqhhTuclwihgklCoRZHWna3e759QTCLrbG1BeeEHHeFCjDbcPzFi5fE/uSpAZIgFWr2v/IDHS9MfR/fvxIyCO8mE2gR4tynWuE6J4KQQ9cjzhARyU5GSrgkN3UVw/MRRdcsYCK1WKmUJhc7qGbPxAsbAH5SBs6xcfY3iDqaExalFAEGoZzo8WUKfqY1Jo/RvhGMUnHZsw0W71078P/DmgUrOdCsjcUSAgxRZD8DNEPmEflEHiGn+/NoKzNgO1MXPADeDMHnJKyavICx5yWBb5trMOjmvZvoJDTqGX+HdvE/PZP4QG8s2y/siVA7VKX8GZ2oZXN+Dj9t5Ny6jRDDGoInopfCRHEqyk5IsIHxT3IFpB2Sps2ylcj5Gl9IqkY2big8isZoFTeQSWVURBzkpPA7iljXy+M1oU5wAsfCNC+hKzeAXrMxN6VKofSUZTf8GKH/w9/FRsCpNSjeYV92v6AQUlMNXaeg9dTZP0kKiMWmehYhRGHmYTrTnL6SK8JwGgxC7QWb1UCPIqKqWWkuAcA9R8847fC4Z/Q==
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Mon, Nov 30, 2026 at 09:37:10PM -0800, Kanchana P. Sridhar wrote:
> The various stages of zswap_store_pages() are broken down into routines
> that work on a batch of data when a large folio is being processed:
> 
>  zswap_init_entries()
>  zswap_tree_stores()
> 
> The struct zswap_store_context is used to pass constraints and data
> among these batching components. The resulting code is highly simplified
> and maintainable, where each of the batching sub-routines of
> zswap_store() can be optimized modularly.
> 
> For instance, the zswap_tree_stores() now does the zswap atomics
> counter increments, getting pool references, getting objcg references
> and objcg zswap charging at the batch level. A new
> obj_cgroup_charge_zswap_many() is added to enable batch charging of
> compressed bytes for multiple pages/incompressible pages in the batch,
> in order to accurately update the MEMCG_ZSWAP* counters.

Too much is going on here. I think it makes sense to batch objcg
charging/referencing, and pool references. Please do those in separate
patches, ideally with incremental numbers.

For the other refactoring stuff, I don't see the point of having them,
at least not in this series. I thought zswap_tree_stores() would hold
the xarray lock once and inserts all entries but it doesn't seem to do
so.

Can we drop the rest?

