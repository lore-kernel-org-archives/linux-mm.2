Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id CDEDC606A31D
	for <linux-mm@archiver.kernel.org>; Wed,  9 Dec 2026 05:51:35 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=chromium.org header.i=@chromium.org header.a=rsa-sha256 header.s=google header.b=ClsTKcbM
Received: by kanga.kvack.org (Postfix)
	id F03886B05B7; Wed,  9 Dec 2026 00:51:34 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id EDAED6B05B8; Wed,  9 Dec 2026 00:51:34 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id E187A6B05B9; Wed,  9 Dec 2026 00:51:34 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0016.hostedemail.com [216.40.44.16])
	by kanga.kvack.org (Postfix) with ESMTP id 859996B05B7
	for <linux-mm@kvack.org>; Wed,  9 Dec 2026 00:51:34 -0500 (EST)
Received: from smtpin08.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay09.hostedemail.com (Postfix) with ESMTP id 016108030F
	for <linux-mm@kvack.org>; Wed,  9 Dec 2026 05:51:33 +0000 (UTC)
X-FDA: 85523372508.08.50DACAB
Received: from mail-pj1-f50.google.com (mail-pj1-f50.google.com [209.85.216.50])
	by imf16.hostedemail.com (Postfix) with ESMTP id 1BB83180003
	for <linux-mm@kvack.org>; Wed,  9 Dec 2026 05:51:31 +0000 (UTC)
Authentication-Results: imf16.hostedemail.com;
	dkim=pass header.d=chromium.org header.s=google header.b=ClsTKcbM;
	dmarc=pass (policy=none) header.from=chromium.org;
	spf=pass (imf16.hostedemail.com: domain of senozhatsky@chromium.org designates 209.85.216.50 as permitted sender) smtp.mailfrom=senozhatsky@chromium.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796795492;
	b=SnA59eV6+VyoVIHzIaZWc5Ycx/9mo8JcHpGlLMm7LhXvBqW/OhTS9FRWOhucaZoyBO29Ew
	wo0xVjPi3VQ3l6g12UKy8tOhokVRv9BAaSxdJ/ta7c9THo6T7ZYteHYfF6ImJKniwmQJ/e
	Q+Zm0CapCLJNWp1D7FXqFpbB1RNVnNc=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796795492;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=RM0fddblDHnveNpmuLxpIYTinec34BPftx/7RtslxhU=;
	b=pNIczUMubnpZ+s1yt5eiuugMLtDS9MVZlUFmgNMWBFZXHRlHGou+sDhFWX9dGOSWdRl5EE
	6+RSMqkWp1PZ67OWoprloo8XmDrP7ShEosXCB1epgQ2OYGY8mR/o5Juo05M46S/wstPeZ0
	HWO01S3r0+GtAUBcU+5CBb0Zuj6JPro=
ARC-Authentication-Results: i=1;
	imf16.hostedemail.com;
	dkim=pass header.d=chromium.org header.s=google header.b=ClsTKcbM;
	dmarc=pass (policy=none) header.from=chromium.org;
	spf=pass (imf16.hostedemail.com: domain of senozhatsky@chromium.org designates 209.85.216.50 as permitted sender) smtp.mailfrom=senozhatsky@chromium.org
Received: by mail-pj1-f50.google.com with SMTP id 98e67ed59e1d1-3b83df6b9baso260423a91.3
        for <linux-mm@kvack.org>; Tue, 08 Dec 2026 21:51:31 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=chromium.org; s=google; t=1796795491; x=1797400291; darn=kvack.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=RM0fddblDHnveNpmuLxpIYTinec34BPftx/7RtslxhU=;
        b=ClsTKcbMKKYN551Rw3TbHXfDrJXtJuo9h0rywLDJJqAzH0AgUGnA/8/for+fULlFFt
         JUu/zOeNKuuHCi9GzBE9/JU2zj0jpcUZ1D4vpp0tmxbVN/yPh4nVKsESouwj7aKqGNYe
         A6uTJPTfIjtHAx0+Tl6X+sQV4jnHNxSULICG0=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796795491; x=1797400291;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=RM0fddblDHnveNpmuLxpIYTinec34BPftx/7RtslxhU=;
        b=H5eaVk51xnCLjAms08u7RO4m3yOpf/8CS6tCHLtcj9VcU+TihxPXmdZ/YlDQMTOl/c
         xEu/fvO6V+hzNoezEYMBgOKUymQvChq7L2BCJXq764XqcjoqQsv8mZfo3cj9GuxCDOSC
         fbeWlBCPc+5e+5XoXRMsAxL6++UY9TTHKFZxfkP/9TfJkrugOHP7aKfaw3baJB0207VX
         ou+c3N7ALIt30M85N8Sk6SZGJI3ovKwToklDYaktGB5YROS5Cpu4Z8Zv79lGvQF1qKVh
         m51BcRcH6iDaB7Kdwpa7EIWtaem++yX2aGX0PRdCN1g8FLWFiBzlSj0XeXywhfGMZLBm
         NcgA==
X-Forwarded-Encrypted: i=1; AL+hErFMifg0YBhv4vB1EkjTV5kpjyfxShzM1/jtMrWyOBO8aKgvAWjOTgDY6yMjhUbVMfGbaV75HESi9A==@kvack.org
X-Gm-Message-State: AB4q+uELElVyLR6x2fZB+AbIsETltZkUt1WkDHu9RJkQzZBtUvz9K6tm
	C68S95vMiKD1Fw3Fp5cGFCLilVLHhGSoR/4vlBtwm60mnbHULvrvC3YW0yXX5df38Q==
X-Gm-Gg: AZFdTZfry2x1yumGb4R91kRTFXH1cJ3PKDCpXEgRH8TYMAPXzuDDvWmZ1rajLRodVUE
	icpCMjA3JaRDDJCz1J00pww2veRpy6WI5bQXhZUwrx21Kvz/gxbp6udjDpheywPfhwK7Yyyuy+b
	8gF6LZVu4ZKpNvVN3Sv2pgX66SlUSIb/smDsnDj74MOtQcZZqL3Aawm2UI+UehXE0Mrx9V232sS
	vc0C2WQrPYpRDszrDNNS7W5JF9lRiV0OxbOGGRX+dHGECThkwSXdY3HaNOOfc59eSJ+3kjBB6A+
	jHkPatrvm9FiflL1Ot6kpTGiCdqniKXnc0XQhx2e5qGpWMd+PyeDRpUqdzxWxYMiFAfxRH3jNJh
	hlbiSszPCRUsBuNqDPsHPCfHs1lXxmTNd98fdincxzlZlDrcXq1nEzl7hi1JhJ/XpMkOeuf/nBn
	z3hQiFEaOVU5a5x1i/zocG+S8cAKfJwjQRww8uZg+f7jmV8ZnFPezj3qH6ImRHmU+/6rhw00HYO
	BJJFLTqx1AHyQEh/puTQ04qY/U29hAIzwhhD434fGVKYusBEzBpCNIAkc4R7ztSZ9sfPhofD3Er
	6n8iT6v7cj43NgukstdJGqnXDw5S7aX5+KIui/SdjbernH+szbjtT2XtgIgFhweMaq0=
X-Received: by 2002:a17:90b:4990:b0:3a8:32f2:f4a5 with SMTP id 98e67ed59e1d1-3b86f386dbcmr2075123a91.53.1796795490954;
        Tue, 08 Dec 2026 21:51:30 -0800 (PST)
Received: from google.com ([2a00:79e0:2031:6:12cc:5172:e86:7603])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b884b0d29bsm458555a91.6.2026.12.08.21.51.28
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 08 Dec 2026 21:51:30 -0800 (PST)
Date: Wed, 9 Dec 2026 14:51:26 +0900
From: Sergey Senozhatsky <senozhatsky@chromium.org>
To: sashiko-reviews@lists.linux.dev
Cc: Sergey Senozhatsky <senozhatsky@chromium.org>, 
	Andrew Morton <akpm@linux-foundation.org>, Yosry Ahmed <yosry@kernel.org>, Nhat Pham <nphamcs@gmail.com>, 
	Barry Song <baohua@kernel.org>, Brian Geffon <bgeffon@google.com>, 
	Minchan Kim <minchan@kernel.org>, Richard Chang <richardycc@google.com>, 
	Johannes Weiner <hannes@cmpxchg.org>, Chengming Zhou <chengming.zhou@linux.dev>, 
	Xueyuan Chen <xueyuan.chen21@gmail.com>, Xueyuan Chen <xueyuan.chen@vivo.com>, 
	Nanzhe Zhao <nzzhao@126.com>, linux-mm@kvack.org
Subject: Re: [RFC PATCH v3 3/5] zsmalloc: add deferred threshold compaction
Message-ID: <axjsODvuWxw3UVRo@google.com>
References: <20261207115852.49249-1-senozhatsky@chromium.org>
 <20261207115852.49249-4-senozhatsky@chromium.org>
 <sashiko-outbox-256374@kernel.org>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <sashiko-outbox-256374@kernel.org>
X-Stat-Signature: 96ahukywp5yfiniicqwnw9ry4jtj616i
X-Spam-Status: No, score=-3.5 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,FSL_HELO_FAKE,
	HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS autolearn=no autolearn_force=no version=4.0.1
X-Rspam-User:
X-Rspamd-Server: rspam10
X-Rspamd-Queue-Id: 1BB83180003
X-HE-Tag: 1796795491-699069
X-HE-Meta: U2FsdGVkX19HwajjsDfUgCSvIcNxt+lg6+D5WPmXBhEGf1Il5iuiVIpQ0i3nFaUXUxZuOEUsO62MqzjzC027z1qvIeH7OHl4Rcos9Cw966rTkdQ1oNP+EINpAa92+oWclgPeGjWJWvMzAAfaj71YbkbKfPU6jq0uSb6Lgb1Q/1gNedaVKM1Y6OX1m4GQGuCdHDC41GsSBoBcctTylQ5LD4C8PWVLDxeXLgGss+v1pmYcvTYYwrUhGm+g6UUGO0tkKusvMx5UgDaDgixi41gd94kXESrXXwKm6bEkCYwVUdLPmyjImm7OBf1/Y3NcuxsDqCDpnQfh9rjFwEhhQL2Kxpo747fP5H/46DfrJdOw9vrLfiJGlbxo8zf3NgFCs7hBDgHDlET1Zbmvd/IlK3+f7LgWUAadAZjxNtSHVfwyPMjIC/0PNuRYmyYX2XI3kNqNqYl810kxpioJbb0viBGH1iMZlR2OS2po/tmtVyruEfT1Vz5LOHBSIVTqvlVRdl5hCQNpCnLh+3f5cklrJ7QUSvwVKSsYv1XXQMA5xCKr1UBQDvY4QuotGlY/bQLanpg416fxXppT6/46KV9qJWFSdYQO2KtzRKi7ooZ4XuvsMDk1wvY+Ni3q002VHsFgvZXb9wHSMhCIByUbG9mxKRJjITNu+nQ5vMaMkLOE2uWnBzsX/9XEMw4tRkHDTFj684LPlOJY1Ajg7UvsBJw//O+L1cL0Dtse3soXMBaOTX0emmZUR+XWsgVwvbnMP6VZ1rTcFmVf5RZKmrTsFJAQC6gphreGYAkCNAu6pzUbjAjQhpHibFH/YhostnZEmMZgfEZoGYteJM3fqXATWXO06yNARS2sfQU4q4W/VVmrIkOu2LDLwr1vrN1/kzYhyRitToSzVa1s6gqRRMwleJsupm6mgjyXb4xMzjV/AfBAt5RFbIiW4d1WpT7raSSVgdU1JpcYPHN4FA69n6wYaQGpQPJ
 RhjJVdhN
 LK2MsWRQefXoAufGAznHXN8sBnQ54/+NQhrj3nj+WLm+bMUVOyPzoex18YjF22K0/QljRwTRUScpRSkvBhU2IQCaGmunrsoq5QFPZxB2vPa3c35fo41flScW+xsOeEnO/EhFDxuDhjPiJ6ur0T1164vJZ2EFZhwPKpknAFGukKCwux0/F2eyYpaqUxBC/GJAqeALhWPNrn82J8zm+EKsMbh0/1Dm94CyOGp3+q9Ojn9rmxyZXWfDHK7JUceoFYdRbChcV6BiAtoqRHkb8fZqJmxbRZm4nMMUakKDovDepLKU5oX31ZGr8xPKCOr0bHznDD0iNWpcaBdj6tBa3oCiu7sS6cBs2AKmJig4Q+wp8De1C6vhSWnqRWD3W72QmWVHsnuGLPq04AkZhbEBTUz6MnvXhZ1dvIhoO4X895bkyWUIEgDJq+pAjbgwvBjNX2U/llJmUfe+jDoxop2LMcs/XkFszEF/XwNdEblVpRVj/OyDgusEqD/TN9L5p1YkhZJM2czTNIpZhJfgzEPclu0P3D+0jdNSVTa0UPEa2Mm3VBCQYkxmR3wqWgleaiz1lwr3/DLeT/OnCs717M9Jami7XBUls44kVos0hiFkNt7kitzVEKH3BJXbR411B5KpW6mNsTf83kPdTYqEpeHi+2QMJmCXM5J9GVgoYedsGR1sOYh59gDw=
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On (26/12/08 11:59), sashiko-bot@kernel.org wrote:
> [Severity: Medium]
> Can cancel_delayed_work() drop a compaction timer armed for fragmentation
> that zs_compact() did not clean up?
[..]
> If the workload then goes idle, the pool remains fragmented above
> compact_threshold indefinitely until an unrelated partial zs_free() or
> manual compaction runs.

Not critical.  I'll see what I can do in v4.

