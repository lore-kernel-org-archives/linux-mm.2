Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 73C3E606A327
	for <linux-mm@archiver.kernel.org>; Thu, 10 Dec 2026 10:22:53 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=QstlXALo
Received: by kanga.kvack.org (Postfix)
	id 951726B077D; Thu, 10 Dec 2026 05:22:52 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 9283D6B077F; Thu, 10 Dec 2026 05:22:52 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 83E276B0780; Thu, 10 Dec 2026 05:22:52 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0011.hostedemail.com [216.40.44.11])
	by kanga.kvack.org (Postfix) with ESMTP id 5CBC66B077D
	for <linux-mm@kvack.org>; Thu, 10 Dec 2026 05:22:52 -0500 (EST)
Received: from smtpin08.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay04.hostedemail.com (Postfix) with ESMTP id E77041A0571
	for <linux-mm@kvack.org>; Thu, 10 Dec 2026 10:22:51 +0000 (UTC)
X-FDA: 85527684942.08.7E58868
Received: from mail-ej1-f54.google.com (mail-ej1-f54.google.com [209.85.218.54])
	by imf19.hostedemail.com (Postfix) with ESMTP id 1BBD31A0012
	for <linux-mm@kvack.org>; Thu, 10 Dec 2026 10:22:49 +0000 (UTC)
Authentication-Results: imf19.hostedemail.com;
	dkim=pass header.d=gmail.com header.s=20260707 header.b=QstlXALo;
	spf=pass (imf19.hostedemail.com: domain of urezki@gmail.com designates 209.85.218.54 as permitted sender) smtp.mailfrom=urezki@gmail.com;
	dmarc=pass (policy=none) header.from=gmail.com
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796898170;
	b=q+o1HbWD/I1UFBBJb2Detcew/veumXjlBIZjOHT1bjh42rAy1YiIVLt6UzERxTbD/6TQCH
	pcFL+pLySjNIJxPWlHjt0btnPcMnCf/4+ruS8ZFuacH8NIRWk2P9Bno9x75Sop5prK1UV8
	9VH+FzqqAlS/po8PnLXtajmbi3XpOXU=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796898170;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=lUllgRNNFVkKRhgZEoLq9hKbqqbJtEUrYANSFtovbDA=;
	b=jjlA0v/h15Xx5KTaYXQY1B47Nkv+3ul+4zLV58ZwEXk7OltPY9zkjbQ9lvI+xPfVFCqoCE
	3a/bk6pNXxf2jWWZ6WUs5ryl4AJ9rtNS5wXfJVeMw0ezAMKX1XN9sW8/pYTCc2Av57WUHs
	loexgXjCmeDBuLmGTk64wfxlsotoqW4=
ARC-Authentication-Results: i=1;
	imf19.hostedemail.com;
	dkim=pass header.d=gmail.com header.s=20260707 header.b=QstlXALo;
	spf=pass (imf19.hostedemail.com: domain of urezki@gmail.com designates 209.85.218.54 as permitted sender) smtp.mailfrom=urezki@gmail.com;
	dmarc=pass (policy=none) header.from=gmail.com
Received: by mail-ej1-f54.google.com with SMTP id a640c23a62f3a-c55ca0025c1so7657766b.0
        for <linux-mm@kvack.org>; Thu, 10 Dec 2026 02:22:49 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796898169; x=1797502969; darn=kvack.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:date:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=lUllgRNNFVkKRhgZEoLq9hKbqqbJtEUrYANSFtovbDA=;
        b=QstlXALonz64e19z4TD4oY8UQFR4YxeGEOe1BMTsTq9oFoOZJ4IxiXAmg7BCgayk/G
         DWx3sD+DQbhM4jKb50bj3OuMcisBqzjajXwrSlTP9MObQp9X25qiAmb/xoHxlBvpeP5j
         UfLKw65OPlegMRoFISCaTlYIe8tDy9ghksaUdg+cMEGnAPuSWMEb8wi6a/w4GAomVZm7
         9jga27GILNXDK93rAgEzfUK1nfEEtMMQ+oE/4csHd4agZjZjnUH54w2ZCZMgGg4P4XMB
         YyOYUWfFO2pH47ie5jbzMHJQJmP1if8kb0IMfuCBs6/OIGDMVwBEsfg7B/TvAoDbIveu
         xBEA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796898169; x=1797502969;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=lUllgRNNFVkKRhgZEoLq9hKbqqbJtEUrYANSFtovbDA=;
        b=U6kdptkHnQ8bNOIotP0P34pfRcC5w6KDQLmXJgKaTH0Mg/w2jRDhYtLM7PlJV98rZ6
         QfA5Egm3Uovn9AbKLH2U4bcVEAeN5PuIZzxEfZWwiojWICSSD/Fb9w3+1XLgRkvZTw38
         /YOmuBExkj5Z+kzmtj5VxYlwDY1XwC9CoooeNV4SS8T6LNZ7S69nr6d5qGzIMCZIy627
         BFJDkyV61jv4EtULKUdD/JXJqSGKUjF49nYLmfPue1+p3f0J4hV3vXWRtoD9K21egNJY
         5feVMbUv/7HQUYNWhk9bOeZGfpirFt93iu9T1KWbiKZG38qxJBRpYYm/0ZHmLQeQNx76
         sv1g==
X-Forwarded-Encrypted: i=1; AL+hErHV5axVgvPzpx59KjSqvAss1NjTqeKVx9qMUHxMWMc2f+HTHS+uwQgw4fM415fBSogxj5b292p7DQ==@kvack.org
X-Gm-Message-State: AB4q+uEh4UGDKn9UHbmyDSLacff39PBTCy5rGwngiAhOJi74msrq46hi
	DyL/PCXKrdmywBZpMWl/BwXcov5g03PH7bsPIUnLy8UjFRSem6bqkg23
X-Gm-Gg: AZFdTZetJSnFS43u2p4rUAkhVrrXnEHrEMTC0uZZdQ7T6OR8LAJHQfTiaIevgkMGSrW
	fTOoKCrewsLP6rRJzEQIj/Il8ucfA7qg2VNBz9+9o99ya7miZdC8xAP/xMNSk9mGIGgfd7UnRlP
	hYjoW8bVrqyRMGOG/NUpNtEktHFnAduNfJCn1wa/u3Fsc7sxN5s/JLGylwO04R1mL8oEdDFrbUA
	qGB0CqhJwDYyn2fBScfSeBsegecz6rL7+/pttyZoEHybK+k0cJwHIMscjLtyDWdJZFnm+DwM4lB
	64UdWjC8XU/6JSMW5C/r6y6cRMfuOMinZYgK94kq1M4YwlWS6uYgMEYLeQvEr5afrpL55P8suxR
	A/PhHyfHIz1ktEpfuNbyWy9Sk3rS4G06uOyvCule+Gbw1aSNuE6Zid2OQBE3MWN0s/MvFnwfg9W
	o3eDprevESEsAJvdSLAKe1UduxT0F9YQrJoes6wKm7cprmpjVcoKEZ58eAP27F6x6m3fjYxwM0U
	ZbtnIP9Tz+3ZWrByKQSckcU35ITqoEZowDDHBe0cmDyNivNrU6GnAoT9KSAJk/90SveXQ==
X-Received: by 2002:a17:906:5184:10b0:c3f:c878:7c1d with SMTP id a640c23a62f3a-c55960f5a57mr387525366b.9.1796898168380;
        Thu, 10 Dec 2026 02:22:48 -0800 (PST)
Received: from milan ([2001:9b1:d5a0:a500::24b])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c5597c9863bsm172654766b.82.2026.12.10.02.22.47
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 10 Dec 2026 02:22:47 -0800 (PST)
From: Uladzislau Rezki <urezki@gmail.com>
X-Google-Original-From: Uladzislau Rezki <urezki@milan>
Date: Thu, 10 Dec 2026 11:22:45 +0100
To: Hao Ge <hao.ge@linux.dev>
Cc: Uladzislau Rezki <urezki@gmail.com>,
	Suren Baghdasaryan <surenb@google.com>, Dev Jain <dev.jain@arm.com>,
	Andrew Morton <akpm@linux-foundation.org>,
	"David Hildenbrand (Arm)" <david@kernel.org>,
	Madhavan Srinivasan <maddy@linux.ibm.com>,
	Michael Ellerman <mpe@ellerman.id.au>,
	Nicholas Piggin <npiggin@gmail.com>,
	"Christophe Leroy (CS GROUP)" <chleroy@kernel.org>,
	"Ritesh Harjani (IBM)" <ritesh.list@gmail.com>,
	Shrikanth Hegde <sshegde@linux.ibm.com>,
	Alexander Potapenko <glider@google.com>,
	Marco Elver <elver@google.com>, Dmitry Vyukov <dvyukov@google.com>,
	Dennis Zhou <dennis@kernel.org>, Tejun Heo <tj@kernel.org>,
	Christoph Lameter <cl@gentwo.org>, linuxppc-dev@lists.ozlabs.org,
	kasan-dev@googlegroups.com, linux-mm@kvack.org,
	Sashiko <sashiko-bot@kernel.org>
Subject: Re: [PATCH v6 07/10] mm/vmalloc: undo what a failed
 vmap_page_range() installed
Message-ID: <axp9dfB6gVAGu0UH@milan>
References: <20261203092728.157806-1-hao.ge@linux.dev>
 <20261203092728.157806-8-hao.ge@linux.dev>
 <axmSYSASzxsGQLou@milan>
 <2f703c03-fe7e-4eb3-b39d-2c80f79d0cfd@linux.dev>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <2f703c03-fe7e-4eb3-b39d-2c80f79d0cfd@linux.dev>
X-Rspamd-Server: rspam12
X-Rspamd-Queue-Id: 1BBD31A0012
X-Rspam-User:
X-Stat-Signature: m4pbzehmcy9cos6usg1kiwap79p8f357
X-Spam-Status: No, score=-8.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_PATCH,MAILING_LIST_MULTI,
	SPF_HELO_PASS,SPF_PASS autolearn=no autolearn_force=no version=4.0.1
X-HE-Tag: 1796898169-114090
X-HE-Meta: U2FsdGVkX19uNtdRRHr038IrE4dq3Cws4gDwqcudt5Nb59ThHc11/Nn09bF6f+HrYQGBlhCOdRgtZahhN5sT+HxE83YvR01haZ8pDt74tbmGOB6Ni3ndPxFp7VhAa82gEif8RpTx+Y2QdcDzme6gS92/uqU0vBxIfd4eU5k7Rs544ecIkhlMpRqMnRN3HY9nUsfG4QnAZTsBr2LmOx+jB34uRS5VYLS79bXLSGZjasqyVATxVQ4gqljqbxQdrY7v52+A1BBU140DKrXOVkjQugV3c6cciiQHgdIB3bhNaiNMzxwfb4ltjZFvV2KCmAjvS/wgsR4Lf2Ko7vbT9EcsnhxDXs7ufhsT9PeUmcuDyNwv+VohgxtAXsrHuladBKiQbghlGzi1LCh/F9HjsqbWQo0MyBoluNGJnipAulvuhmfy+QnFLgdLLavyn58FJr2j/VKUK0nXElKoeo+e8m994pFhmFX2Xs0G4h8QKH/QKsr+4zuUeqVFG8Vec7uI1nOzTlRwcibWpnMiV1HIQcCqfd5ekXWiQn5dUKsi/jia/D7xqgRVAEFJOxHW6B5hIScZaXevEu7D79nw/6JkyC4RGP17uHtY6+2e9rm7JTr8hL1JsxGTPUQmxgKd/rFqOL1i6tvy3Ab5v4m1y0nZOzy2/irXrTbp080JJYPqW5AIWVITKqqM+O3blDwYuHT2vHPQoAyS7oV1pVNx/KshEXYGkdl4rRTtbTWgmumiVY6fEVqWXagi9qju/XhzEgWlohUeWjYLfUrUJ/vjuSuQ7LccucYBQL9xqWUn0HdEihAqlVcbQQdQMvIkxyutVrxCEnKIm970vCjAjcXYmpXoT9xX1bQ67MM0wljA8kiOYuE4ndk/OkNRRpFaXypVP1/reNFLDqofUJPxmbq+yWRnF2SOtgdCjA8EJ6pA1TKdPUSKXiQMkrZmh8Pw3wpKKH6WqromeXnpYfBo1JaK5E/elmx
 vd9VAsj0
 DjmROrnfiUxR9Nfbal31dcmHZHMRCmkd8obdl9VWlA1/o1ulM4jhC5u8IbKquQPx5vAAGDhDIbuICK1TWQO7E7ReQfn7oRGGcokstpg1p+stB8+NkDFVRvf32B2HvAGxS54dro817VOgF/PvNI5p1jOSTk3skdgvmwXRhbLoOE7SAmM2MmmC7+RL2wSwJZZ13l/g9GYVsI2JyckT6e5R65fXWlCDRRpUAClIJMGKFg80P075vSObh1hSFAj0QFICUKz868D7CbxDh52ipqkkOYAW8d2kFHV10xz4CGeR4ZzhkpQ9hpNa65eaotGo/cevU6A3PP2lesWbWEYzDk1AI8+mx8cBHvZ6Nzx2FLWHfjUuA21puERFeyTGoy37HiwJzv68HrPgFSLQKnJ3fOU6HJDCmPPaFKJJQEMd62biSSRQh7pDZt9IalIlMGRay9HeDWWTLxPG7CGkA8Z6SfeaJApRIDKLCH0eskyRanVplqQ1iW8JNmvH0Ele7xMKgKVvExJJos2jRa+TdOlH9VKPSklHlUTgJ9NNNNDMLhxInaYd5E/p0sIB4J3rXrg0lV0KeBnSDv6ScJiddsZKaTRTsuSYK/Ds/BSgTufqUtflX80+QvQVEkvx9HijDA7DNqxqJw0rp3Z/26jIP9A6jywAiZqR8ZJr+ZgIofuLfs95PoW404/rVLnV52m6EkCkp8SVPNvgLb+vB5012HnfTGnTo68mT7npewj5rCpD4p156djXVOM3uGjo9ZPb9pnhY78iwd/k+XCvyFg+yn1kpTKjhdgpZ5GSGNZryMMfiIk8r3BMD2LLYH0+5mOachqaSV775oGHc
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hello, Hao.

> >>  int vmap_page_range(unsigned long addr, unsigned long end,
> >>  		    phys_addr_t phys_addr, pgprot_t prot)
> >>  {
> >> +	unsigned long mapped_end = addr;
> >>  	int err;
> >>  
> >>  	if (WARN_ON_ONCE(!PAGE_ALIGNED(addr)))
> >> @@ -372,11 +384,26 @@ int vmap_page_range(unsigned long addr, unsigned long end,
> >>  		return -EINVAL;
> >>  
> >>  	err = vmap_range_noflush(addr, end, phys_addr, pgprot_nx(prot),
> >> -				 ioremap_max_page_shift);
> >> -	flush_cache_vmap(addr, end);
> >> -	if (!err)
> >> +				 ioremap_max_page_shift, &mapped_end);
> >> +	if (err) {
> >> +		/* Undo the part the walk installed before it failed. */
> >> +		if (mapped_end > addr)
> >> +			vunmap_range_nokmsan(addr, mapped_end, true);
> >>
> > Why do we use vunmap_range_nokmsan() here? Shall we just remove PTEs
> > without flushing? Since the mapping failed and should not have been
> > used.
> > 
> > Just __vunmap_range_noflush()? Why do we need to flush the caches and TLB?
> 
> Yes, the mapping failed and should not have been used. But we
> cannot guarantee that nobody maps the same address with different
> pages later and then accesses it. We do not flush the TLB when
> mapping, so the stale entries stay wrong until somebody flushes
> them.
> 
> This is based on my limited understanding; I may well be wrong.
> 
No problem, i also may be wrong.

We have a reserved vmap address space, i.e. via allocator. If we
fail to setup PTEs. Do you have a real example how, when and whom
it can be reused?

--
Uladzislau Rezki

