Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 2B4EC606A31F
	for <linux-mm@archiver.kernel.org>; Wed, 30 Dec 2026 08:56:48 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=suse.com header.i=@suse.com header.a=rsa-sha256 header.s=google header.b=DNj2JkEE
Received: by kanga.kvack.org (Postfix)
	id ECE866B05B1; Wed, 30 Dec 2026 03:56:46 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id E7F526B05B8; Wed, 30 Dec 2026 03:56:46 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id D6E2D6B05B9; Wed, 30 Dec 2026 03:56:46 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0016.hostedemail.com [216.40.44.16])
	by kanga.kvack.org (Postfix) with ESMTP id B1A8D6B05B1
	for <linux-mm@kvack.org>; Wed, 30 Dec 2026 03:56:46 -0500 (EST)
Received: from smtpin04.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay08.hostedemail.com (Postfix) with ESMTP id 33A171409EE
	for <linux-mm@kvack.org>; Wed, 30 Dec 2026 08:56:46 +0000 (UTC)
X-FDA: 85600044012.04.B1C0F49
Received: from mail-wr1-f42.google.com (mail-wr1-f42.google.com [209.85.221.42])
	by imf28.hostedemail.com (Postfix) with ESMTP id 00080C0004
	for <linux-mm@kvack.org>; Wed, 30 Dec 2026 08:56:43 +0000 (UTC)
Authentication-Results: imf28.hostedemail.com;
	dkim=pass header.d=suse.com header.s=google header.b=DNj2JkEE;
	spf=pass (imf28.hostedemail.com: domain of mhocko@suse.com designates 209.85.221.42 as permitted sender) smtp.mailfrom=mhocko@suse.com;
	dmarc=pass (policy=quarantine) header.from=suse.com
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1798621004;
	b=dGJ2zIqJNyE9mrVkaNRgeGDOOnTs2/qbfR+xdvEeAO0dTODKn2TOaHhq4aDF21xZG1dwyM
	RM9Ih7/Y5TabALpt5LocR36iSjHDt1BjXyUfP/UveHLHIsOZnUcFBfGjgN+ylnWhv/zcPn
	7+mor5avrR4z3PbX8DVXMDftKmntQ2Q=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1798621004;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=AJAgQwZFQqD5g6xuBIjwVttKiGRoE1/5Lk0HFev8FxQ=;
	b=Bh2A41B12mL6oEa4i8VdPYdiGN6ujm1vmZsVmP3FzKuusAuMV8aGZHmGnP5Npj7ciq5Jx3
	nPRpZUtBt7PzsEG4lugrzUW2s6NzcQ9byHxbZDI59wEwhx6Gy3ie5vsII/+ORwdBH588KM
	emkV8NoP+o5uYlwpxXzneqQenOSJmHY=
ARC-Authentication-Results: i=1;
	imf28.hostedemail.com;
	dkim=pass header.d=suse.com header.s=google header.b=DNj2JkEE;
	spf=pass (imf28.hostedemail.com: domain of mhocko@suse.com designates 209.85.221.42 as permitted sender) smtp.mailfrom=mhocko@suse.com;
	dmarc=pass (policy=quarantine) header.from=suse.com
Received: by mail-wr1-f42.google.com with SMTP id ffacd0b85a97d-4f156d4b91cso2608552f8f.3
        for <linux-mm@kvack.org>; Wed, 30 Dec 2026 00:56:43 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=suse.com; s=google; t=1798621002; x=1799225802; darn=kvack.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=AJAgQwZFQqD5g6xuBIjwVttKiGRoE1/5Lk0HFev8FxQ=;
        b=DNj2JkEELuYpL4GpH3PMEqhdYSdPtO7BkHD9JwOaqZSCJ4yDHnnjruA7i6PVnNwRC4
         J8b2iH9Lf2DiN5nKHvn/zk4H5jzR51igrCqj2wljJzuI3wDazgWbR5d9wBGmltCDEOW8
         pOmOVSe/gKz8RaCaK0mpm+vFSHUnCVvvVSk1WKCc0z46o2XsXfT6Q8pPV5F1WXhH3bB8
         o5xFEjW2m6txv6pOU9MKvktezGykCS7Mb4Ph2j4tnQmiTpOVwfy0kChJFvrf2RMCz67s
         6nEYyE97LffTlQh/298A8LRFwCUEc7HoP3S2ZTgOIYXD3TuTRJVHCjdi4fZjX4CucHcN
         vesg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798621002; x=1799225802;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=AJAgQwZFQqD5g6xuBIjwVttKiGRoE1/5Lk0HFev8FxQ=;
        b=APna2SK49oSHNarWAVHiIScTdxM4RAHRpjVXIZg1G1fEJN4mujbsPE7RHSeuOxv+V2
         ycGREbz0pH0sBSUrolHqXvIYHOz78C2RxFQM2UdSTwLX/gtHpei1DpIVhNp01lPXSQfm
         OZjnN4CnAmLPOOnLi8hIRqInBNsJQdrXbmXwhrh8ELRQepirg3D9prfnXfyJOTacvPsH
         HyXHz9w1svjPMSuv00gRYNvlTIIpk530D10TgELxWEvHNkPw416LEF+9z6Lj1uWdGa/3
         KEanXvvi27k9Qcv29zh/wn4XPPbzyWf4ZfGte9iK84GcDEzIsLvfr928Yn9O0ze2aidD
         WBKw==
X-Forwarded-Encrypted: i=1; AL+hErHPzECenbOti43XgJuS67oDHbT2poo/gcZNl8inQS0K29GU2EiVrAh5kTiZuv8Tl4fdaej6gnVDkQ==@kvack.org
X-Gm-Message-State: AB4q+uHpBsy44gBshxWbe4B4YUKPZXMYRTFagm0FoW+jVq9PM//8nHXa
	j/7b2ETg5Ec6y5BeejtwSB8t0+eNjo3VbMACyG1TL6WxnUMpLGRT2DrTLvkQRWRyRT4=
X-Gm-Gg: AZFdTZcGuSPziGNIYmJGW5lFWK1JgG0mk3OP9frPP4HkJnEFmQEAPrcUTeWf8DSV8nx
	ZWRZEHbr5WAaThiBlXdeJineCvnKk5HlcbE+3etUcvWacyWh4qBB0hgaEhgzXbgsHaUSQdbbjf/
	JaXIKA0iU28rhQxBa9PdZQ1W0xP+mpFj5sp2PK5yPI0wZ2mHwV0eKiQaySo5Zm2ZE7qmVdFlai7
	fu8GLnjBReGsY783tdCFfgImyBtY99JKo9EWR0zfeU79zskS7ECxH+ovMe1Jglk8Ld5/GgVxRAM
	W4/qE9EVr4BxT0+adjga1g0DPd21+h4gmWk4lpPhnb5JS3rhI4a3zU0HzoV6Mw9Qx6PhnuVm7eI
	KeA1EJ544sxg/cl3ChrOMks+x+66fN/t0LWXAnmdLTGi5SofPKbs/D+yK3lbfY+E+74xjng61w6
	m1VCZXP5vbtqus3c4i0fYWZR9sjjORoWKL2UHMO6aIHdgWII178+N2phoKEYpcgcUAzj+2ak/M7
	oRzSWwXs6uohQWzO827NaCdQc6A7ZvGhch1OzyiWuVp40ZDK9tC/hgTU8hcPXgDT8fB7YXeUSnY
	aN+l2OSTKE6xXbXW+M5tpj9i3gJGbmKxp9z8p60J9mBJYVUnFFGXgwfFK4Lghg==
X-Received: by 2002:a05:6000:41d1:b0:492:9630:6a7f with SMTP id ffacd0b85a97d-4f00e1d850fmr38974371f8f.55.1798621002542;
        Wed, 30 Dec 2026 00:56:42 -0800 (PST)
Received: from localhost (109-81-35-19.rct.o2.cz. [109.81.35.19])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4f17bf8cbf0sm3625816f8f.57.2026.12.30.00.56.42
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 30 Dec 2026 00:56:42 -0800 (PST)
Date: Wed, 30 Dec 2026 09:56:41 +0100
From: Michal Hocko <mhocko@suse.com>
To: Roman Gushchin <roman@kernel.org>
Cc: Robert Kolchmeyer <rkolchmeyer@google.com>, linux-mm@kvack.org,
	cgroups@vger.kernel.org, Shakeel Butt <shakeel.butt@linux.dev>,
	Andrew Morton <akpm@linux-foundation.org>,
	Johannes Weiner <hannes@cmpxchg.org>,
	Roman Gushchin <roman.gushchin@linux.dev>,
	Muchun Song <muchun.song@linux.dev>, regressions@lists.linux.dev
Subject: Re: [REGRESSION] memcg: inflated memory.current and OOM kills on 64K
 kernels after f735eebe55f8
Message-ID: <azTHSZzrhf1JJouI@tiehlicka>
References: <20261228175443.1531068-1-rkolchmeyer@google.com>
 <azOARAprF9M7BUnp@tiehlicka>
 <CAJc0_fxvOBRFtiLqKoe-+6-OVnE9_Fd6TuTaDSAfCFHjoF2pWQ@mail.gmail.com>
 <7ia4qzezreo0.fsf@castle.c.googlers.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <7ia4qzezreo0.fsf@castle.c.googlers.com>
X-Rspamd-Server: rspam05
X-Rspamd-Queue-Id: 00080C0004
X-Rspam-User:
X-Stat-Signature: arqz3ujgw3m5gfsxg8fgb83mcwsa9er7
X-Spam-Status: No, score=-6.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS autolearn=no
	autolearn_force=no version=4.0.1
X-HE-Tag: 1798621003-583054
X-HE-Meta: U2FsdGVkX18ObCDR6SEq6LKtQ3KqxNJbc/EL7qQaITspIvBbKi9d+xPJMeXqlXyJrVew/8JZv5x5vxCi6Dgm47mGLA+FfxiXmbLtDHlX9m55Tu66FZ92MuO3QgqhO00o99uzuOpPophwndbpjTvztNSwcO7Ejr/tSYKUv7TeJBoq7ZGp9tDnr70Iz5y9PUuhQzleq8Ps12xIfmenyTUUIYxDt1ncDjGLCNi8hkjyO6JHtbonGvYrOBNTIeFeSWQzUvpXqV7WaJEYhE2ZMnJy+//+IXvV0cQILgQvtIadpg7IIdF+ft/ZLGlc6nh2ci6NBUbN5WtABNMIFn0EVLwAMWGYCiwD8oiwB9m461G8chRt1YgXrdj7Xn0McPkHk9gNoR6ie0UUl1u0ht8JS09MqPstcua4fX+XvwxcWi05YXUJT1bHtEY1M4inPuH7ZEJYPRXTrygTYGPyeewO58d00409rDcnFHBqXUAOIn/AJpLiHT9/dpf7fzLDOJIGbOvqq/jDKLgk67v+nXvyXPd9+g85Oe0k03qu9EdtXHLWAp+AbyWn6+RCTIFZXgOQ7MmOUPTFfsXrXimmXorzLOFo7+V9hgfdgO+NBQrp1dtQRBsN9YWkZin/CdKuBxTEpWX5CEjZjZPAhJ3O7NGnbaKe5/lZ8ArjggfatxIj7uhh08eBtCavJJMuWLjbGxoqJm9wMDGkSRJxlJsJDN0bkcu7GTeLWSxwFKu3l3f7KcPVnHuE45yi/NMavUaS8yHZGBDvF3phU+oYJE7v8YIt2S355uOQrE5V22q2v/iaisRsctpDgUZKo8vdd724Uiy3sBDXIyrjfJHsBlsg3jDEYNqzU8ABmbyLsimHvjq2H11b/WljqesGLnd2mrfsLsGrXtsjXsZurClsPGwgG7W9329YI2rp2N5kzDzQzvDAOwjZeIrj0nwS/91XWwTlfKwT49SbbRyq36unMs0LhlxfRNq
 q53By1gb
 xE8e0BzSahVfuIkID1o+e2NnjoroIpJRKdc23MjPA/ZCKwcFvdOMWstib2hU5VASrRcL0WG3vXMmloKX7MyJgMzw8g3d9wD8NWz46kr24qAuo7uoX3si7NP8BdgSAh5ycrp0g6QcUvHNgMciqyQ58Vr4/sxKskpIw69dOX5V3QkFzhZj/dse7sGE4nqz121+t/FpHcZW6oWYeU2Hu8/809a+6k0WDXPhQ/7Bq8dK1uscKuOd9Ic5nJQ1bQ+CwlaXtIou8N5fkyoGgJ0JPirHsM/igBrEwIxyiutD/x7kE/ydn7lUhLjRmQokvTIZOLcAusybQKPanqEu/8I0cxe+Q+Es2neN+ZMwaPuCDgo0BNcR84Vmpq9enDIJ65e8pKgVZWCRC3TkX5CWu8ZFwagJtsMmaFXYU7XKCfAX+KWxeGhQmnr1NaJwmbQhZcL1AyM8v+HyOtakGsAbgkcwUNgeVMr2YczojiEK9bsV1T0H0tHmJqK9aX9bE7YNPlf26QmlSuZuzL4S8MPgM3ZwYMH+wA/5L51G0mm4tiXBE5gBbSYEMCewHtPIZbhAd+VO4VtsL9VYx6kOuzvT5SEo=
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Tue 29-12-26 20:54:23, Roman Gushchin wrote:
[...]
> Michal, wdyt about redefining MEMCG_CHARGE_BATCH in bytes rather than
> pages?

most of our charges are in page units AFAIK. Slab charges shouldn't be a
majority of userspace consumption in most cases. So I am not sure this
is going to help all that much. Or do we have any evidence that internal
charge "fragmentation" is a real thing?
-- 
Michal Hocko
SUSE Labs

