Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 1B2CB606A6BD
	for <linux-mm@archiver.kernel.org>; Thu, 17 Dec 2026 16:50:33 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gourry.net header.i=@gourry.net header.a=rsa-sha256 header.s=google header.b=E1V3okQj
Received: by kanga.kvack.org (Postfix)
	id 2C19E6B05B8; Thu, 17 Dec 2026 11:50:32 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 298B36B05B9; Thu, 17 Dec 2026 11:50:32 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 1D6506B05BA; Thu, 17 Dec 2026 11:50:32 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0016.hostedemail.com [216.40.44.16])
	by kanga.kvack.org (Postfix) with ESMTP id B0A6E6B05B8
	for <linux-mm@kvack.org>; Thu, 17 Dec 2026 11:50:31 -0500 (EST)
Received: from smtpin01.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay09.hostedemail.com (Postfix) with ESMTP id 47058803A2
	for <linux-mm@kvack.org>; Thu, 17 Dec 2026 16:50:31 +0000 (UTC)
X-FDA: 85554063462.01.F4A48FC
Received: from mail-qt1-f179.google.com (mail-qt1-f179.google.com [209.85.160.179])
	by imf08.hostedemail.com (Postfix) with ESMTP id 49255160009
	for <linux-mm@kvack.org>; Thu, 17 Dec 2026 16:50:29 +0000 (UTC)
Authentication-Results: imf08.hostedemail.com;
	dkim=pass header.d=gourry.net header.s=google header.b=E1V3okQj;
	spf=pass (imf08.hostedemail.com: domain of gourry@gourry.net designates 209.85.160.179 as permitted sender) smtp.mailfrom=gourry@gourry.net;
	dmarc=none
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1797526229;
	b=w/83OhEb77/AR0gdrWEcaTc6ZayCk8MwMfYKCufm3Fe6UZS/ixy9xe17lAI2dFZjOx/8xL
	+y0zwfB078KwjLvOsC2My6Psfx60ni0cNodBE8r9Gp3OIsyovOEShXPKtKlrfaQIHRMmlq
	NRBbi/9AjSpDQ3bo+pvmI8+sRZKhCck=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1797526229;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=j14Xxc42rsETSOiLuA53HMSQYl20I9U7dNc8DnsmxlA=;
	b=KKnC6Pn9NLLpMVivMiVUlveFCRRKsgFoZnuHfSiprXrkU/HxtzKaEW2g8MSkrMeHimdOiH
	ES9XYTjNcR430XPI9HkmtOAnmuCYAROjib+8EP/MzPzuLAzHmsUAu5EjBMBaagmmWp+l3J
	ipY9va3m0ihK3xWUAQ15CIlrs17ZEyE=
ARC-Authentication-Results: i=1;
	imf08.hostedemail.com;
	dkim=pass header.d=gourry.net header.s=google header.b=E1V3okQj;
	spf=pass (imf08.hostedemail.com: domain of gourry@gourry.net designates 209.85.160.179 as permitted sender) smtp.mailfrom=gourry@gourry.net;
	dmarc=none
Received: by mail-qt1-f179.google.com with SMTP id d75a77b69052e-5603e0fe3bcso10074341cf.1
        for <linux-mm@kvack.org>; Thu, 17 Dec 2026 08:50:29 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gourry.net; s=google; t=1797526228; x=1798131028; darn=kvack.org;
        h=message-id:date:references:in-reply-to:cc:to:from:subject
         :content-transfer-encoding:content-type:mime-version:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=j14Xxc42rsETSOiLuA53HMSQYl20I9U7dNc8DnsmxlA=;
        b=E1V3okQjLRbTp2n74X0TAWF5qhaxMyGFUpOg++g56DCZTe4++GJmMGHewNUoDWG2Vt
         ScGJeGA1ILl4ro5DmYAty0iMUMZXEVNOHFn9r79cIuFFN1wottNoq16vNOONBRXxsyBu
         7PzBbQbRDPJDHbRmo95Y2ZtSMiSksqqHGmG2jZvL/Kzc0CP0SK6hN+8Q5p335UWu8kZZ
         Sl2Ftl/H6cJFca+quS4aPsjH3razRR0O9HzZG+W6RyPpPnoD2oUxbpQd+EO9icyqKOKq
         0c0pk1mhNV3ZuDjxFgZADrBW4VS8etERKPRHaVGHmyrjrnxlCOPKz2AN86WTj0YI24zz
         dc3g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797526228; x=1798131028;
        h=message-id:date:references:in-reply-to:cc:to:from:subject
         :content-transfer-encoding:content-type:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=j14Xxc42rsETSOiLuA53HMSQYl20I9U7dNc8DnsmxlA=;
        b=N3sg6xk6R2saF1ekqAf2/TZATx3Nt4wgJPxTS/rp4Jrs6TdAdO6WayIqqKAUtLE2l/
         +5b0Hz5tWFDMi5lpFj3xJ52wl8IMYeEsdyiYU66bg+OEdVZ4MqUTllse8Kpad5mjzxOS
         mDhCqfTlNKOsdZ56+AsEdw8rp6j/JHEwd3It5xLdoAvXb2dkrTza9PE7ZUmRIjSb90ku
         /LGF5GgaqFF8I2fXfwjKmp3wfRL3Rnhj3R1NeiShPxapQuNTJTxrIIDPGhODLVt1zK9s
         b0BYj1C5dZ7UQjQ76PTugMWxrLIMWEIilN26BX1RM1sdpeeMu0bx1Rz6/eo2ZqlsUAWf
         LrQw==
X-Forwarded-Encrypted: i=1; AL+hErEMAKfHDYpzpKbGDXGg7K/mN9dR2iiFnfG3DoQAdkJujTOWM3W2ebwCyDG2HQ+MgUSiPRu2WePaxA==@kvack.org
X-Gm-Message-State: AB4q+uHShnr6RYh9LLpKShAcd+pelNmfZ1J7AOQUitOgOP2ucc95dBLy
	hi8o9HVgxz4gW+MsUpjx8f7WEALxKVll7Lme8MA2j982RhoAdDN2GMVcYJzmvS0pA5E=
X-Gm-Gg: AZFdTZcG83x80cW9SjcqBjctmwlrD8FIVWibyV0KlI7KyxTA4M13irUJNCkx1BYS1qW
	CAqYQDI1vEEO8oeyHnfKfapDBqDmmgj91BkNWkVi7oClntafkdv74YILqHNSJfuZCZIZAE+Pe2B
	dm8J7Q7XYbgOnnozy4ubq8S8qSNS6g9OtFTWTQ9SK++9JDdT7GIB2VuqSmIqMj/FStceZvyp4kN
	qWDvfiEk1nCcoAexRtVPB+VL0Z9PTox7Yh1lc7M5w1r0yBAeJrSC2z7bneFgO4YE88QrgYgxk5E
	EnE6vhFDbvnLfhAA0qX8rj9bXw0XCTaIhQy9pMZRNVPyXh9M2VwAbxRVBU9wj4gOqftZErKhkLB
	OOpBMofO+Rgd/a73JB9BX+PUHtmuTJXZz0e1lGMXGnH53nhqY5ynkpJFZebiHSl/4zD2+Yi6910
	jiLv2Ee18FX8MDz4x00M45eAjOgnlN+NJ081/RApFGwWLDsSK/ddrOQ1pPG0nQrwu75yQnXfeOq
	j2Z7LyVjKsTEOY7IjflrXM++Th+6IJjrShRJWNl2EIgee+xuNmAe7Q1puz9Pgkn4iHCdLCkG9MP
	BrhFwhJKT1kYmmePM8doMvth/ceFK8mairL7aYgMsPPa2goHpD2zNlIlEXxetaKs8pdO7AMvRP+
	WMjdJd8ZZw2mp8qAATqR1p8gdE5A=
X-Received: by 2002:ac8:5d11:0:b0:560:4ae7:159f with SMTP id d75a77b69052e-56050a9f5cfmr32327641cf.35.1797526228230;
        Thu, 17 Dec 2026 08:50:28 -0800 (PST)
Received: from [192.168.50.27] (pool-71-191-145-202.washdc.fios.verizon.net. [71.191.145.202])
        by smtp.gmail.com with ESMTPSA id d75a77b69052e-5603e0b1e4dsm48090901cf.19.2026.12.17.08.50.27
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 17 Dec 2026 08:50:27 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Subject: Re: [PATCH 6/6] selftests/mm: cover mempolicy nodemask bounds
From: "Gregory Price (Meta)" <gourry@gourry.net>
To: sashiko-reviews@lists.linux.dev
Cc: "Gregory Price (Meta)" <gourry@gourry.net>, 
 David Hildenbrand <david@kernel.org>, Zi Yan <ziy@nvidia.com>, 
 Joshua Hahn <joshua.hahnjy@gmail.com>, Rakie Kim <rakie.kim@sk.com>, 
 Ying Huang <ying.huang@linux.alibaba.com>, 
 Andrew Morton <akpm@linux-foundation.org>, Arnd Bergmann <arnd@arndb.de>, 
 Feng Tang <feng.79.tang@gmail.com>, Michal Hocko <mhocko@suse.com>, 
 Wei Xu <weixugc@google.com>, 
 "Aneesh Kumar K.V" <aneesh.kumar@linux.ibm.com>, 
 Ingo Molnar <mingo@redhat.com>, Peter Zijlstra <peterz@infradead.org>, 
 Juri Lelli <juri.lelli@redhat.com>, 
 Vincent Guittot <vincent.guittot@linaro.org>, 
 Dietmar Eggemann <dietmar.eggemann@arm.com>, 
 Steven Rostedt <rostedt@goodmis.org>, Ben Segall <bsegall@google.com>, 
 Mel Gorman <mgorman@suse.de>, Valentin Schneider <vschneid@redhat.com>, 
 K Prateek Nayak <kprateek.nayak@amd.com>, 
 Baolin Wang <baolin.wang@linux.alibaba.com>, 
 "Liam R. Howlett" <liam@infradead.org>, Vlastimil Babka <vbabka@kernel.org>, 
 Mike Rapoport <rppt@kernel.org>, Shuah Khan <shuah@kernel.org>, 
 linux-mm@kvack.org
In-Reply-To: <sashiko-outbox-265795@kernel.org>
References: <20261211-mempolicy-fixes-v1-0-25d5529aa0d6@gourry.net>
 <20261211-mempolicy-fixes-v1-6-25d5529aa0d6@gourry.net>
 <sashiko-outbox-265795@kernel.org>
Date: Thu, 17 Dec 2026 11:50:26 -0500
Message-Id: <179752622683.2329398.4904355023341964302.b4-reply@b4>
X-Mailer: b4 0.17-dev
X-Rspamd-Server: rspam05
X-Rspamd-Queue-Id: 49255160009
X-Rspam-User:
X-Stat-Signature: nobetobe8ywah5ypwdnqtx3scuf8q4en
X-Spam-Status: No, score=-9.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-HE-Tag: 1797526229-224819
X-HE-Meta: U2FsdGVkX1//QrVx+I6Z/2bvYtEURqRKl1/Nms94PrCFjCurxM1qWOGXO7Rrix2F/CfHS7FrB/ApQCsJ+qPce9FKZUMqox3Zp1injz7lB0qwyV9/FbXWyWeZ6ynRpmtvGVOB1YYwdmTFcuS467QPvAAI3b36TeEwfXtNMgzGOX0Yyr9O0DDKCxIW8jtp3r/by5IylGKvRT9j/MEuFSskTbOa5K3C3eGa6F3Dw7R05QeV4YLMzb4f0tRBV/GpQOYwX71RX12hg/abyE9wp62S5jcNvCg+63iOBKYpzuJdSI5FBj8au3zcEIwh5cJdyf60aTUjhqxK9Tl+LOH8ZSzCwGIQNpI+H1KvW+zXOc4zYdHoeD0fXGjwu7xmxGGCe0VyfdeC3O2k8/sKbDsN3uFpKdzp/Gyp8rCarYHB6sIZB5D51jyxEPF8+xcl08xjY5zz8zgzsC1sZC4uzv0qZpjZobtEZy9FYfCBr331DtKavjjVRA75suYr4GPYS5MWqclVLf+g3lgvmmgt8Td3Hil8t8JSDTkImXC5HXHsOXbdVYRXX8Z8222DkLGZBLck7sfV/1+zcj/vFG9oG2HdL+3ZIocd4kgQvD8cwRoDPIsuplqHXhQIFEuytcoY6D0B+ijq6b+mj4tP6kdF5/I9eB878jKVArWSLiANnTQF2F2trIGBTbG/Uf5AgCjfw0SvwXU8bwNhVkcdxHKmKODgei749rok3IY1v/UAzIR55tsEhqg/elp1w5jA7svw80noasL1AOzm5ZDNj5hHrGvHpTictv9D2nzc3h2JJdenwnojWsIdBK4cXwrLnUdMriKOwNuje2kzkLD9DlekuntXpnZoiZWAZOWoJPDAzFyuwlA9+ofbL3EKQuWax2SQFjxIZc6ZRZWDMJPqqoVmAcAkD5VbM97dfXoZGiilqeV45RjmbDsSR/DZs7VIfhuIGuyzUhQB3jPzV32zMQxPrMu8HtX
 ZW6MDjpT
 vLkfrbV5FQWFIM1GxZ2xnl0offVTTxbYnmWmucLD0VD5+2eQJDReGa4Gbn+k7Naaqp6TG9lWq43HFC9wAqucg+3nOvG5seaC5zfdoSA60g2Ef7K2S822JesE5amWz6PzwL+bbOR2Fw++cAQV5dBXzdhBIRFXTgeYibV+7xTasujaj5WxXG7M0YTli7WNR6TCe7YtcoJb2YXzX5ooylciezDi5hYwoPdiT9fiYy2S63snQweRPK8c3JXg9n0hV6fl700twQfacMkIvqvRqt6J/0O9X9CO8lXkjGLyC7hcMfk4PkCK+ZP9zQUHQRgklAVvgdYGRY6kgMF/RcTQLHxBv9ddxHcdKMPFMvh9iocJvmTW2lkLxWW5uQo3uqi9LxULP0gCT/n7866sQNolo0KCzpUo46Tq+5yCTEGO5fhoOMELwhk48l7BPhcIjQIf7BBus8i11hzLL78YTrrayIsknKeYKK+ANJ6QcHCbVBorNYui37ngvsoZKkNhOW2GNdVk6/kOsoub/cXBqm8+2ho5WuF0d5ZJoNqGElxshwsIgV6x7pAv+YNwkmxDXFS5pa7x5E1UcUvRsShHyxoFIZsQV+vIKrA==
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 2026-12-12 16:39 +0000, sashiko-bot@kernel.org wrote:
> Thank you for your contribution! Sashiko AI review found 3 potential
> issues to consider:
> - [Medium] selftests/mm: mempolicy input_padding() scales quadratically
>   and times out
> - [Medium] selftests/mm: run_vmtests.sh fails mempolicy_32 without IA32
>   emulation
> - [Low] selftests/mm: mempolicy_32 rule omits CPPFLAGS, LDFLAGS, and
>   LOCAL_HDRS

I will clean these up tomorrow before the holiday chunk, but there's no
rush for these commits so please don't prioritize it.

-- 
Gregory Price (Meta) <gourry@gourry.net>

