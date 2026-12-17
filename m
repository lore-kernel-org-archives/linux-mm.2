Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id B1674606A321
	for <linux-mm@archiver.kernel.org>; Thu, 17 Dec 2026 03:10:11 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=QKoVznzQ
Received: by kanga.kvack.org (Postfix)
	id A0FD96B05B1; Wed, 16 Dec 2026 22:10:10 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 9E7266B05B2; Wed, 16 Dec 2026 22:10:10 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 8FCCC6B05B4; Wed, 16 Dec 2026 22:10:10 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0016.hostedemail.com [216.40.44.16])
	by kanga.kvack.org (Postfix) with ESMTP id 687E76B05B1
	for <linux-mm@kvack.org>; Wed, 16 Dec 2026 22:10:10 -0500 (EST)
Received: from smtpin29.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay09.hostedemail.com (Postfix) with ESMTP id CB018801C9
	for <linux-mm@kvack.org>; Thu, 17 Dec 2026 03:10:09 +0000 (UTC)
X-FDA: 85551996138.29.3DA5C01
Received: from mail-wm1-f49.google.com (mail-wm1-f49.google.com [209.85.128.49])
	by imf08.hostedemail.com (Postfix) with ESMTP id 9F841160016
	for <linux-mm@kvack.org>; Thu, 17 Dec 2026 03:10:07 +0000 (UTC)
Authentication-Results: imf08.hostedemail.com;
	dkim=pass header.d=gmail.com header.s=20260707 header.b=QKoVznzQ;
	arc=pass ("google.com:s=arc-20260327:i=1");
	dmarc=pass (policy=none) header.from=gmail.com;
	spf=pass (imf08.hostedemail.com: domain of nphamcs@gmail.com designates 209.85.128.49 as permitted sender) smtp.mailfrom=nphamcs@gmail.com
ARC-Seal: i=2; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=pass;
	t=1797477007;
	b=BcNgOgG1y2ZJDBBxtyZFUsCmzlbKTdbNmbU4WcxebteCbs6wgX9u0v/8awCPxSLj3Ut0oi
	g++8YaH1zwsC9B7DdSWCLhGDnr5YuLqmcMIRw5+8adCP05qqGKZ23ieI3VKVqP9R8kec5V
	ZpkVEsWCoIFWwv7TkpeZ00TXMEBT1kA=
ARC-Message-Signature: i=2; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1797477007;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=FsQ6x7LuWRWJ4hstAbmuLoUcFiASFza3LH57c2DspPI=;
	b=uRzUMWl7IScyz7VVu165+sUXqeOki1oEKBl+SC19sb2zPvEN3FPrGRY1dflYKYwZJH0koA
	dqCPPvX9BUKjrAV06jmFuFA5N9uhe0DDDxm6kNitTACb8eZ9jNeX8tRR7xaHivZqzhHLi/
	WH3FFOwaEUmM0bjORQejxl8nZRgUYvU=
ARC-Authentication-Results: i=2;
	imf08.hostedemail.com;
	dkim=pass header.d=gmail.com header.s=20260707 header.b=QKoVznzQ;
	arc=pass ("google.com:s=arc-20260327:i=1");
	dmarc=pass (policy=none) header.from=gmail.com;
	spf=pass (imf08.hostedemail.com: domain of nphamcs@gmail.com designates 209.85.128.49 as permitted sender) smtp.mailfrom=nphamcs@gmail.com
Received: by mail-wm1-f49.google.com with SMTP id 5b1f17b1804b1-4bd84544573so2045075e9.0
        for <linux-mm@kvack.org>; Wed, 16 Dec 2026 19:10:07 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797477006; cv=none;
        d=google.com; s=arc-20260327;
        b=iUbJU3IuJRUdnETLiALKyd2ayvfDfdMqYkn0Z7KyToaZjtPEQAop32dfgKPyp/l6s0
         iqEIBBhxw1EZkxHM3MGUpf3QCt81zTYZ1NMMN9zY0FvCYNwNZYpWwCZZQ3tLEp7sye2K
         1hnMm3AXlr7OiT/hedhUUmFRD4UAkC1S3hjBI3MkoQtIy5SXkxZQ4meuj928mhneSuwL
         dyCS747MnEPiID41K9v08fkCaYz6ARQZRAXEnshnkfmnG07+oWFRxIDrnIgb1QYNQE+3
         r8zdYooQRbV+Ya96HQVxpRDOfOQQ/sxc+MbGCIEONmgOkELTWJVWO1XSYxGSb/mUw7Wn
         FPNw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=FsQ6x7LuWRWJ4hstAbmuLoUcFiASFza3LH57c2DspPI=;
        fh=idXWuVH/yNVlfWKozmVGeIBWs1v4hM+Yr2Q0wmQEthY=;
        b=RgUo0Ywrsp++KgC5brQ1RM2kCzjBurJlZShkPqIMrg+cCYlUiqAFyttnb5BV1wnSxg
         gf92m998FGUCHtxdYC2ckIsdV/FoYO8Cj2ElaG4wZFfJpEmXkRkxMU3+qmmbch/64/HP
         DiA+V4e1C0Dys2LaR1F073zY+5ZIEaqf4KhBJmZs+iYOnAVj5uh+RlaH90v6X+pb4FoE
         o4hM++l6sTs8hbm3sHG8h1sUnc1IYa8P50G3uqDiAdBmjJ+/zIMn3TSaf/QD6+n0CPND
         BLjJOKjXgPvDGFVDkDk7NcCf+Eiah2ZwzAojsjfIMD4PovBMJWcxQlwFn+j0917WhC2c
         6dkg==;
        darn=kvack.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797477006; x=1798081806; darn=kvack.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=FsQ6x7LuWRWJ4hstAbmuLoUcFiASFza3LH57c2DspPI=;
        b=QKoVznzQeqLUoPIwqkNMgj2/kAdqWIWQM3ubyvAD521ejzaqg+vZkZwQVzcA98igTy
         JPfD3j/2nQ+lXl3T269EYJgEoV4QGHHo69WLuBir+hbX0SSFwaxzlIcD5KWVBwBay34U
         pdszHj17+OxeLvAKqUJccw2sgpxjwEKypjiT7cR80sa5yn2neclheRNGuq8WsUul3qCK
         Pxp2/DWaOsQVzM8wyRqgBB89ByWOg3/BvpISvxl06cms7C/XQgzcwS0goqSKoLmdRSTh
         VoTX/9kQXYQXYyTKYAlVFnIyiC6X4PEiYedlhIRJWW1fjAxet59bsSIjdbl6P8aYv9Fc
         vdIQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797477006; x=1798081806;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=FsQ6x7LuWRWJ4hstAbmuLoUcFiASFza3LH57c2DspPI=;
        b=cTlpunSQbmItTf0vKFf+DW3x2iv/Gu2mE5+75oABg7xzKhQESrjzKe+hh0rMCcVgcO
         j9cOK2o/7FU7n6GbLqZYpOpBmGeOHWj87X46cnCkCmuYaKVMwncvQ7/KufwRB+Ws51Bl
         Gg2mqEevjLFAY2jSBnT5hCJjMDGcKbZywbuUTltow28SuFvixC6A7c9dOtPuTNosKMTY
         y1ZUAg/DQB1vAwXrinGs5HIzDNFqfLucpb4lWwxsabaF6eW8kBXbkrx8ZFmVYj5lcZC8
         swAO42//EowaVvGkv4ZLrrlsz1mX9htxn92I5mQHmwQRfonFjsFJ5nesmynzChj0TMs5
         mGPQ==
X-Forwarded-Encrypted: i=1; AL+hErGhoaR0F3TnIXWbiasSKWUiGSHlo+w74/gB/nNOuOzGnBglQSinefMlXbyzKBcuGtWyk0HDjpXJ3g==@kvack.org
X-Gm-Message-State: AB4q+uFtYshjh/P6a9noB3NkvuX8FgT+18bqPG85IcZOKhJp56gLF5Jr
	AJjG/l8rD+Vz1CopOFUbF7BMZmzaX9vV370lPHDG9OXX5lH8egwCPCSNlN4NZxsbNfWPKXOxHOf
	ALuMiWBonMF082Iku4hEdCggc88bnNW0=
X-Gm-Gg: AZFdTZdrYXfFtM9ElQLR/ky5Dw/UsAQm+hmmriVfJnrvAgTUtRnJdSH63xz5ut5HV5r
	sKWsk2qFCBfeO7oTU7bfvn5JWDv84na9n/xraoie6JYPQV4Pl5a15aypAdmGLPep+F0fGSKo3gv
	Smx+f4btZoEW/kVif6zYnH1AMEMDE81m9mSgXvVfjISSv+wtOw40InaG6tPZxVB6DS83Kgxkf6q
	Zjh+TOb6cTdBssF4uA3rb/acFxLaANGeZAesl3aaCF/PjPNKsvjsMEngfqTtGFq2w5yixMxGLYl
	/nRyWLvB1dLi77ZkWoA2MGNoSU2fJTp8D8qq+6BZWdvm63PyWI+WjGLfWo7vqVNnrzF0fCBBmNx
	EEJpm5hpYmYeuz9wTOchX/il47TNGYF2oJi80s8bC+hKkjLkMBXiVtL2qD7RKFQFgvV/jFIyAk8
	E6cByCK/t3tkvYXZP8KyS+YO0xOIKYDeetLXr8mbG/HhRO3NFN9sIlEpDbHvpZRH8XoVsx8YMsu
	0M=
X-Received: by 2002:a05:600c:524f:b0:49f:ce78:356d with SMTP id
 5b1f17b1804b1-4bd9e0ea970mr8208475e9.30.1797477006304; Wed, 16 Dec 2026
 19:10:06 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <20261211163954.2782889-1-yosry@kernel.org>
In-Reply-To: <20261211163954.2782889-1-yosry@kernel.org>
From: Nhat Pham <nphamcs@gmail.com>
Date: Thu, 17 Dec 2026 10:09:54 +0700
X-Gm-Features: Aa3M54pqIRt_rQFgnXpIpwBY55yL9w7dqBjiGIszre-DBdPMmYJuj8DG9_VHPTY
Message-ID: <CAKEwX=NqoBOKMWZN5T9XmDQ_t5L0KgrNSvbtxawgvV4pSN=VyQ@mail.gmail.com>
Subject: Re: [RFC PATCH 00/10] mm: zswap: batch entry freeing
To: Yosry Ahmed <yosry@kernel.org>
Cc: Andrew Morton <akpm@linux-foundation.org>, Johannes Weiner <hannes@cmpxchg.org>, 
	Minchan Kim <minchan@kernel.org>, Sergey Senozhatsky <senozhatsky@chromium.org>, 
	Hongfeng Chen <hongfengchen@xiaomi.com>, Hongfeng Chen <chenhongfeng0212@gmail.com>, 
	Barry Song <baohua@kernel.org>, Chengming Zhou <chengming.zhou@linux.dev>, linux-mm@kvack.org, 
	linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
X-Stat-Signature: x74xnifuept99at9sjjrz36p5s56mki6
X-Spam-Status: No, score=-3.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS autolearn=no autolearn_force=no version=4.0.1
X-Rspam-User:
X-Rspamd-Queue-Id: 9F841160016
X-Rspamd-Server: rspam07
X-HE-Tag: 1797477007-114937
X-HE-Meta: U2FsdGVkX18BD37bkWXp27Q13iIVvPDm6Cv3sNdx5CdGvF9j/AWKefnucYsCTQ3mjWnBPfsm/t9q3vzG1pJQ2YNChErYyBDoMIB4BPShiedODCLygi7WmK/Ph8JeQp+EKet0Dki7fs5HRC4yemshkHkW6XSbjWZun/841Ioai+eh7QmQdNvdk/nPhzmaLff3sYnktk5PqVIKZbd22zoNZPLoR3dn9ovi+/3hBjxgJKaDdn0FcwSI3d3qBeZJfGJ6RZiVhlw+UJQV/IhYD6+YXKzQ1bJkAn/L6Xrl54FL+Nnd1v+k0Hh74YaP5LkY/N2jbjucEFWiZoUqh3FHmKzF2F3wbA+baCAyOO+7DnYLzy17SezermnY/z0zALwfhgEVLung9wdlbF1TDI/cWOP0Cp2yJ8yOy5BwCtlAFM3i6tL3/HEkXBaXiga6roRmjlOYjDO1CuIenfyW3GKSN+dohT2V14z9nZIH6K94TR+vctFuY6YSPIsR4FHswuki/qnOdRrjRu+5ORo1ns0F8MMvO+/tKXnyHnm/Yhd9fXD+N3R3hbzxAzRry0xGLKw5ndqjV4zzGHbNNdeEjwAqg6B62Mix2kKl/Eg32OeiWcy8buDw6Zz6FiVm2CxsATrtAvK7XNrOxjXZEn/QZCsXTlkj0fbBTJH+q2zSG7ofB7ixqWEAyCH1/fQb3A5SqL9sg+5cdW/vVng6P81oKrBkMi9xPZn0iXrdFq34AMtedCQf1BWKUxU5EEtFf68YDyDCMedgKzEcXN8817/JJSEzvxvA8uukPNLjlAKKNEJKJ1bpUbi4d2A17Hlpkkz6CiF9TGaEKsVHHkNTLbcV8bQZJUSAWt29UTuMKxpG9nIuJ6bvyuRv7elev/ny2PdR3i2gyw9hV1gCj78ZaN+8fia1U0yeVBMNUEJmgmzbfTu0WN2sF/BIvLJ+pF0Bw5QNSpkO7VRRWKYT8Het1hbGQh0JAOf
 fcZ7hXXL
 fKBZ2SVhNKAoqgveWH0JMnk+Owvjnb32rmJ1Bx7goiSA+qkOxpdfSs2AtbO1SwyT+WGFfzkInrFuI88VUqWG+J2DA6Qzb9fLG8Res258mCxZcf/Z92PgPkGVZufW4AEGoUaiSBjx4haVvMwTOFNMG/PozcUSq5+CoP2aqAGVD1vXVMEzgY+TEBp/vrGqMIOYwP23rrFp5KP7/CP+lv+kBKurkEQZbwHxdYono7HtokqS4XcI342O0HQe7E7bEL75E+ciwVAR9CjPWq5LB/FFsmllVfkJIOCc15SaWd9c+Vw9VvVUjxzomF96rr80dNPM/GUjRU/EkuthQnUs+APjSdNYHj/mDUI9CqlNTdhNjUYiNqGMOQgiCbyplD1XBMbnDUQeZrTcZl9wjGOVeGj+X00tiico6nhLoWVujyQZoEhempv6m0/2HpH/rtNAIhS+8ZrGrBg8x3FhHKhNV62xDdSJIzBYn5kQ3wiTqS/FyhngIh0uIB7r0nYompIHbYNtrrKasacypsot3KxQCBFea+OBeckUGKBYXQkMRIuYIr6vA0FvT3GJ7Z4TAhjaLSPFNd/NZz6Cw5YhqV0W7WfTQEtYoodjyDf8xrqlXCssiFPfTuuh+XXVhvI2CWyKEA83Rkr2QMpmaYc9/gGM=
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Fri, Dec 11, 2026 at 11:40=E2=80=AFPM Yosry Ahmed <yosry@kernel.org> wro=
te:
>
> This RFC series speeds up freeing of zswap entries by batching multiple
> operations, both on the zswap side and the zsmalloc side. On the zswap
> side, the biggest gain comes from batching the LRU deletion. On the
> zsmalloc side, it mostly comes from batching the class locking.

I've always suspected these 2. I don't have the trace anymore, but I
think I saw some production traces where these 2 are the primary
source of contentions on zswap side (obviously outside of zswap the
other locks are worse, but still...)

Thanks for working on it. I'll take a closer look at your approach.

