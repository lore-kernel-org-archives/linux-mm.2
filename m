Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 009BF606A33E
	for <linux-mm@archiver.kernel.org>; Tue,  8 Dec 2026 10:49:52 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=CIt38yAy
Received: by kanga.kvack.org (Postfix)
	id 21C456B05B0; Tue,  8 Dec 2026 05:49:51 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 1CD6D6B05B1; Tue,  8 Dec 2026 05:49:51 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 0BC986B05B3; Tue,  8 Dec 2026 05:49:51 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0016.hostedemail.com [216.40.44.16])
	by kanga.kvack.org (Postfix) with ESMTP id D89DD6B05B0
	for <linux-mm@kvack.org>; Tue,  8 Dec 2026 05:49:50 -0500 (EST)
Received: from smtpin21.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay09.hostedemail.com (Postfix) with ESMTP id 6DFDE80BD9
	for <linux-mm@kvack.org>; Tue,  8 Dec 2026 10:49:50 +0000 (UTC)
X-FDA: 85520495340.21.D904514
Received: from mail-wm1-f52.google.com (mail-wm1-f52.google.com [209.85.128.52])
	by imf05.hostedemail.com (Postfix) with ESMTP id 8F93E100008
	for <linux-mm@kvack.org>; Tue,  8 Dec 2026 10:49:48 +0000 (UTC)
Authentication-Results: imf05.hostedemail.com;
	dkim=pass header.d=gmail.com header.s=20260707 header.b=CIt38yAy;
	dmarc=pass (policy=none) header.from=gmail.com;
	spf=pass (imf05.hostedemail.com: domain of azpijr@gmail.com designates 209.85.128.52 as permitted sender) smtp.mailfrom=azpijr@gmail.com
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796726988;
	b=nlesuC63mdb23QyNWvYZSfONRtdDg1d9Dux+9YP+Vr9Ag3qfBASZ/Tu/vIouRBsXQcJgSh
	k0HJgP5SIBlD1Ufjt1sg/xvIsSCv9OEZImHvceuxg8Pfy0UW9PwTlD4B8sOeH5KyvVjRpb
	caM0TmQP76z0spDJEAhpwL74DY002ak=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796726988;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=83bJeABZ6cQ5WR8Cva/wtf6UA4WDTaR5att44urfIdw=;
	b=1ka/4TuYYT9L1co900pxs+kjrlz+jXKNa3rrcI44YQ+jb4jUBa77c4KpGZBi+G+wW0QGQn
	i+DpUrDeKewFaEeVRuzidAxlf76g14JfnZcnb9rftIirWKLh3N5KPJescN10eDjknXynxX
	XGwyD0Djt6OJbJDcsXmF9Z7diBdRj14=
ARC-Authentication-Results: i=1;
	imf05.hostedemail.com;
	dkim=pass header.d=gmail.com header.s=20260707 header.b=CIt38yAy;
	dmarc=pass (policy=none) header.from=gmail.com;
	spf=pass (imf05.hostedemail.com: domain of azpijr@gmail.com designates 209.85.128.52 as permitted sender) smtp.mailfrom=azpijr@gmail.com
Received: by mail-wm1-f52.google.com with SMTP id 5b1f17b1804b1-4bb666304fdso6558945e9.0
        for <linux-mm@kvack.org>; Tue, 08 Dec 2026 02:49:48 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796726987; x=1797331787; darn=kvack.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=83bJeABZ6cQ5WR8Cva/wtf6UA4WDTaR5att44urfIdw=;
        b=CIt38yAyY2pZPMakBKW82eYOlgzrMxfeVCWSRKC2D8D2NPOUzYMuFdv+DT9tSTRP/v
         Rhhyr+tzQ0jNpRS8t3cgzpRDpVXbz/iafft45sepWAjibzCfmuYpZpBMWpaDjLiWabLu
         V5ElL8FZax73FLYaljHPtlvpHh799i49tIVxGubjTUHuwDyOvdGaRZtf+9ojYthlXXZ0
         4QuSYLd3feVPD1PH6qP3EzvzMLNY3VwiuHFVbJrohkCkBa1uQE+ROEaWPhB6Q3OA7IOV
         0KLjsnX1ea1KFZ0mVNRahAKMIYj97gbHzaQq8KsBWj8o3uYRN2tt2UIfHx5mGeYYgOio
         /LNg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796726987; x=1797331787;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=83bJeABZ6cQ5WR8Cva/wtf6UA4WDTaR5att44urfIdw=;
        b=zgXGwSsgRKBBOl+ODhANO39QK2i9s+l2wckw2M8HRhcnWd1OSqVqmhRuaOu6zl7E0Q
         6am5m6dT9yeENtFuyNNNN1BetggeC3qjPwZfsSuN1xJ9B7/AFJ/FUJn6b9mUUX0u4pZi
         ixPBgmSGkIBztAEOJZh2JoEuyvvQKbnJEn2IEeILXp0SM/8fqscsO1Ak+/igmcGD3re8
         9tUECd9JwS371o23E8tmKHned7dQ7l4j4hnlAj8zb9w3Co8zETJfilXhmhxxKJwCMr2+
         Z0ke/FyGdaQNh+Oa7WGtldwgU3H4XIgNTj4w3ej40BPNbG7adotUHt8ItRknFrGUMYu0
         R/1g==
X-Gm-Message-State: APuU4Z9L5Xzk6tgZeBXcKuw78AnjLqXyGaAb7HvdOtfDxlGWKuda1erZ
	Cg8lGu2DwzUrqNj6+Cm9uHxzEbmhiju4O+xX5X81aoZOae6lUhehqKjt
X-Gm-Gg: AZFdTZeyTIVrLSV5wq8wfyRNOf4HNdpwxIrpeR1Qa8OOUXNhnDMCwRCU1Q1xunMeKXo
	yW1e3J+AfdnftduzfSTrJ8svBEhVwyuT3A48ZNgtXQYHA2eSvs/tediM879Jb07/aiR/nAO4s+A
	abDeMvUUe3LyAazj+1gaH/p9q63UMQCNnbIAMmaeStahtlEu5kCKKcOvunz1xR93Jjku7+8+e3K
	t+IAWdXjkbgtlfhrdFMKDMdrGliSqfcjPXxC2+bO/gOwKflNYYlGwdQah0ssP7i536DM7v4ke9q
	DX9ROdgozSNiD0Jrjx4jHe4NP6lW8mdkeqDWEbAgp6rql1nFrPN3xQUkoRjZWXIFdTLWf4XnRGw
	WqUtAPi9K5TNUPadzpt27Ly8tVwPmBdRiRz2GI47tMAZ9PyA1QAgQCLJamN05C1PHmLu/wiJbjK
	VyRBWAfgVMO8RuzmUXgeXhmJwDBQi/ADEVlK4Qg1iHCLtEYJc67BQw0wDq6oK+aatkXArHQZXjX
	xtq7TkSyuUKt2bBn91bs3PGSfQ3X57l5j6zASR6u1maNdc2Gwflkm+s6P2ZY9fS+yBvHr6p/PXe
	N7uNEbQKJnJik/XiHEFswuYN0e2uUwierjZwhv80s3lm5ipeEerrbtc=
X-Received: by 2002:a05:600c:5681:b0:4ba:7a0:7b67 with SMTP id 5b1f17b1804b1-4bc06c54a9cmr34072745e9.3.1796726986867;
        Tue, 08 Dec 2026 02:49:46 -0800 (PST)
Received: from [192.168.1.22] ([83.231.69.9])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4d172e41d6asm30807002f8f.25.2026.12.08.02.49.45
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Tue, 08 Dec 2026 02:49:46 -0800 (PST)
Message-ID: <a2f8df3c-a241-4663-bd9e-c6919ad74911@gmail.com>
Date: Tue, 8 Dec 2026 11:49:45 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v3] mm/shmem: don't allocate the replacement folio with
 the folio locked
To: "David Hildenbrand (Arm)" <david@kernel.org>,
 Baolin Wang <baolin.wang@linux.alibaba.com>, Hugh Dickins
 <hughd@google.com>, Andrew Morton <akpm@linux-foundation.org>
Cc: linux-mm@kvack.org
References: <20261205165318.114891-1-azpijr@gmail.com>
 <af628b36-422e-4c06-b5af-cc96fb827556@kernel.org>
 <f6ff9bfd-2653-424e-909a-183dc7fa1464@gmail.com>
 <6bfd39b1-83cb-4806-8933-59e619af4f35@linux.alibaba.com>
 <ba1e2772-661c-474d-8db4-f7047b0316ae@gmail.com>
 <d0414210-26e6-4643-aa19-91a7e909a4d5@linux.alibaba.com>
 <7ec52db4-20b6-4994-b2d9-b6cf1480f590@kernel.org>
Content-Language: en-US
From: "Jose A. Perez de Azpillaga" <azpijr@gmail.com>
In-Reply-To: <7ec52db4-20b6-4994-b2d9-b6cf1480f590@kernel.org>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Rspamd-Server: rspam11
X-Rspam-User:
X-Stat-Signature: ahgjgn3qbei36xk93cqp1ta7mgag3zad
X-Spam-Status: No, score=-4.5 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_SANE_1 autolearn=no autolearn_force=no
	version=4.0.1
X-Rspamd-Queue-Id: 8F93E100008
X-HE-Tag: 1796726988-415989
X-HE-Meta: U2FsdGVkX1+ofP1oDtmV03kFUOYEBEzWb+ubU1XARkIPH2j2XBu9klCK+nBFiJIcodCVabBayKcBzpVX9veIQu92eH8C8IwBpRRKttxSlwF24j1Lm96Z8wo6kr5EmwJggMrBmwUTlW90AmVQXSFd969EtiN98mOf60AeQ6YTGruuz4dreUVsAtXFb0iHs6hcPdQ2TygHbro/8Idwo/ac/DAUUtalRbizN4sHrhKuqfUZKg2WS7sIOhEyaFbDCF9eInSoXv5+J4TEAwIuBjrcTviQ3vpCgJ7roittp22PD58I347y23mvHzi18mPD46hZVwd+T/2YgW9YQKU062xhLOyPy29RtWgCaKQkmFbEi/b0NaB5df57cDxEmy3QlmXWA3lqKY3WtVuC+yeb5ZgjcLpnZHghiSbCtlc7ZbSaeqJHDRO7mV+jQXYpC0HKHE44ZegarlspXpBzJv8yYvsKp3uk0aNLCxgk9i1tldWLzvNvg5fgJKS/1vB/s7+HQPqWHuIeG6lwc29VsVflq5kYkM15qoCcKSsaPTDdF27czNkbtzZBjcoS+ZQS+wDQf2wvr+ipeWPJtrQQCBCnoHI/tdGfOQywLPQAs8hkY1p0TGhShoZeU7TEOKQg6PfA8+AUDD/vIm864pHQAYI4oIg/Db9AaGIvldKJ4oy3ofLgoXMP1AXsm9sNosoi14E9x1t3pjYa2ZGXWs29BiWo14HkBC/zKk0nwiwvFKOVBvGPwH/8nbaSfiBDkYJnSoQjiwqSkAxtYRN6zN1c90sVecPgvQLHoqOktxP3dObIRy+WgYbHCmGVBUK8UFluzROmGdspZ82SrcsaOm5k91hGNDFD/Qt0URddeAB7yefMYxf7h3QGMVh0TFQ63mCFO7DtFtDsMbHGlr83Awr/YVYYh1aLOCRuD7GJda8jZXBLi69itWbwvMWCJ4qoZScjBnaaxZ8aVD4qjRaznToQ7r2V/OE
 d2ny8mjk
 pSXH+zCEKZjwZB5PTfy3e20R7yY0eOSbYRMgSLHVRt36vpVEjoQ19GiZwXfskiJtx64QlUOmhBlsWoAbturRwjcgGo7MYFAwwOERFxCkxbpEstgqenEFovrKg9svkifrbK+dFxDB32xRRgH57h3scSslaZ4aB8texI0oz0oD1oS8xbIF7Tj7ai2PNTCt05G6pcE1sNh6Q/njOKzPuXqkZdocvjPTWDOI/KC15fjkCuIo2ayKIvgiuFAtUeYxQKn0Bvxre+eMm0iA/qGN9H7bn4BFMc/Mw+yZdNcfs2HgEGV6NFSk+GhEbbpXXHofsQPi2p4zC73HJn7VIKlJHlH6npEIEyhg9iEv76BtouOJ6pOpjDTds+tlz1PlUP0TwxFFyCEzJBnem9tAGZrRFh/4nG8/xLrXGTxIyXlzeWW3jzdaKKQrtE4GgCzc867YWBkhGh8kxnQaWYKYDMLfSVo1JkvhbUaNpOTjWTzfa6qy05OaL0jq1vnv7HfGS3UUF0onIR7haxjfn7bXWJopXt/MKg5Pi0nYrf5aYmVXLi79Db9AEAvGO02UL5tKCC98nuKQ0x/7k9wtvEnSJyEc/aI/2wFSbQRK9LBVkn2RDhW/7GMZz90byjHDoyKdcEK0bs2Y/6tBEjZfrDIsrb5LLRUnyOUo6J8YYieneu30L5VG/pyXC9tn17WiOmrKDfEUntpai5lK5LrQcEYTmnmQ=
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 12/8/26 11:30 AM, David Hildenbrand (Arm) wrote:
> On 12/8/26 02:56, Baolin Wang wrote:
>>
>>
>> On 12/7/26 5:57 PM, Jose A. Perez de Azpillaga wrote:
>>> On 12/7/26 4:18 AM, Baolin Wang wrote:
>>>>
>>>>
>>>>
>>>> As Sashiko suggested, we should add the Fixes tag:
>>>>
>>>> Fixes: bde05d1ccd51 ("shmem: replace page if mapping excludes its zone")
>>>>
>>>
>>> IMO, I would left it out since I couldn't find a deadlock chain.
>>>
>>> if you know of a case I missed, I'll add it and describe in the
>>> changelog. otherwise, maybe David can add it when applying, if you still
>>> want it?
>>
>> I haven't hit this potential case either. Anyway, no strong opinion, up 
>> to you.
> 
> Maybe Sashiko is wrong (it happens :) ), so let's just leave it out.
> 
> Jose, you'll send a v4, right?
> 

yes, sent it this morning [1] without the Fixes tag :)

my bad for not replying, I completely forgot.

[1]: https://lore.kernel.org/20261208082841.24611-1-azpijr@gmail.com

-- 
cheers,
jose a. p-a

