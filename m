Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 1BC99606A33B
	for <linux-mm@archiver.kernel.org>; Fri,  4 Dec 2026 10:53:29 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=UQn7G9Xu
Received: by kanga.kvack.org (Postfix)
	id 3DA526B05B2; Fri,  4 Dec 2026 05:53:28 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 3B1796B05BE; Fri,  4 Dec 2026 05:53:28 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 2A0626B05BF; Fri,  4 Dec 2026 05:53:28 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0015.hostedemail.com [216.40.44.15])
	by kanga.kvack.org (Postfix) with ESMTP id 065896B05B2
	for <linux-mm@kvack.org>; Fri,  4 Dec 2026 05:53:27 -0500 (EST)
Received: from smtpin01.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay02.hostedemail.com (Postfix) with ESMTP id 8634112030F
	for <linux-mm@kvack.org>; Fri,  4 Dec 2026 10:53:27 +0000 (UTC)
X-FDA: 85505989254.01.8A6C6BA
Received: from mail-wr1-f42.google.com (mail-wr1-f42.google.com [209.85.221.42])
	by imf18.hostedemail.com (Postfix) with ESMTP id A6B4A1C0008
	for <linux-mm@kvack.org>; Fri,  4 Dec 2026 10:53:25 +0000 (UTC)
Authentication-Results: imf18.hostedemail.com;
	dkim=pass header.d=gmail.com header.s=20260707 header.b=UQn7G9Xu;
	spf=pass (imf18.hostedemail.com: domain of azpijr@gmail.com designates 209.85.221.42 as permitted sender) smtp.mailfrom=azpijr@gmail.com;
	dmarc=pass (policy=none) header.from=gmail.com
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796381605;
	b=tQ4CFwUousrMa4YGu6CSiwUcUOShxrc6SGezVOUFYP41LO1GVsjaxeSJSOCl7lCXc8FHlZ
	jlD60myYYBMjq/WZ6YHRQpqA8K80xnXJ8gwhhbj/MZfxT7y9QZMrOVDYspzdqbnelsa/5D
	U4I0IfN7kEdwTZUwGzVjlork2MHMmU0=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796381605;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=iBr73E95fHKhyrIwL9Gp8Y2yZpH6iFicFvBR+bU2eoU=;
	b=AcQFY3RkFS5JxBWegCi83ivPowYoq0QMPDkIGpJrz2DM2iZc3EZ83GFMT89uBRtEmCKZHz
	XSOVNG2XlIsRKHidUhFMdkc1MIuIRgSdtOl3IhASOOALbAMm/eXHP7xR+vlItvCg70Wb8b
	9+P5hvpa8Xb8815smdOW8oR9EZim9UI=
ARC-Authentication-Results: i=1;
	imf18.hostedemail.com;
	dkim=pass header.d=gmail.com header.s=20260707 header.b=UQn7G9Xu;
	spf=pass (imf18.hostedemail.com: domain of azpijr@gmail.com designates 209.85.221.42 as permitted sender) smtp.mailfrom=azpijr@gmail.com;
	dmarc=pass (policy=none) header.from=gmail.com
Received: by mail-wr1-f42.google.com with SMTP id ffacd0b85a97d-498f5fa4f70so727389f8f.0
        for <linux-mm@kvack.org>; Fri, 04 Dec 2026 02:53:25 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796381604; x=1796986404; darn=kvack.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=iBr73E95fHKhyrIwL9Gp8Y2yZpH6iFicFvBR+bU2eoU=;
        b=UQn7G9Xuh44HG8R31MgQ5BmRBeMKAJxmMrk6zrrYVbJyLZW555mJboK3pPJ0a/ss/C
         XK/BTdJbPWDelkw5hYdgPWxKDNSK54d63QhuqUcinrxy7RseB7tlbJyVrxONDZd2I00G
         mLfGiXhoVwHPb4nHblAv/QRsjDqMz9sL4sQvxyw/Uq/8V7o5gqJxXldmp/guoO4bTwjb
         zFo0kn4rYYYnf0yl6cB715ETlIFSE4AJziJab4BuzZxb2yyRhuVn4GDtFub5kuBAqYNm
         2k7DyI0e0Z5kJDHKOmlSLSf6xIWgDQfMKGymkH0MRXthBlNKj6SurDGIBPw01+1h+UPo
         u7hQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796381604; x=1796986404;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=iBr73E95fHKhyrIwL9Gp8Y2yZpH6iFicFvBR+bU2eoU=;
        b=Lcv65alr9Fv1qrNsQdRLIAuXldj/D8lb99EP+Bx0+ovBc+YmmeFB/+yJf2aapVYpyL
         iHzQvwVSaq8n0mLOrHMTE7Qk/6OfK0TTULIQZg2g1jOUjSmlW/3Xg/RArwErnwcbuK4h
         CLH8IU+hS36B7MNFi0i7UMkjAl1ayXQS0FtOCHh8Vx2ql/wfPCDcn37NS2VbNk/DeZGF
         Y3hcUNq7KlM79u7MRvO8JQhojTvMI7qvkH+l3YeconBHj1zwztNuc5xBslBlRmGzC01u
         HrXHnqPjflzdY35Yl7XA/kwoYa9lfLx5z5jRg37CAZHzwCkxUtLALiFUmjSPiCUfPBlQ
         cnHQ==
X-Gm-Message-State: APuU4Z/TLM6dviIT7PrF13qalhfAfFcY+HwY0JEIFRCMwkBcUHMgqb4p
	si/JISsfvbRLnY19WHGxkS49azVYibGLh3+arzOISBqidwSostux2q3/
X-Gm-Gg: AZFdTZdZeYaaWDbOnq4/g8IXagVeWSM5DSI4dbfzb2MFdkfy1/Mn2WS2wBlQuQ1ysB/
	t4W1A5OAbV6y+eAZGKVtyX1KF4hvcGUfMonlNzTzxKv/MyG0G6MzzFNKl3dt13wcF74CdCHalr6
	QnRWV6E6oUATLiAQ8hmsT6+LF/ZDawOm81stjzQ5d9M7EDHb/uLNZD0iYe17K6qEc7PXGxSsAKV
	PsUDGBYSJXrDwfh3veI5H40QnOS0oMiLd/R1ysZfPrT+Gw+hYqEwteirlKbgNI7XW/x43uplnmP
	/cN+e51xSP2EIyk2z9hkEiKTgYlYqbORa0expFfv9BlzhDS/0FazTcFw1u6IrBCOonPOeX1JAEr
	8WXVot4GiJFY1fHKpQgX1sjf/fDReXvevix9te9H8Mep58DG+uMCFVmS6fqL6pTBRpN8+YIgIJh
	XluGA4PLWWw62xsim1ZtqreGtNBXx0ETNm6zuh317yJn0/QoF/9L3LkJsvYXd8s4LMn1dg4AYOU
	vggKBlTuZPUPn6qHychPVMWxmwRpfFojirrlBgv2JvyPvz/fX/mjhWIBFyVDyF7IQ9PLrH5vTVj
	QY6LWb367A4GyFkTQ1Qa2Ik1wWXS6wwR1TT3BCQEdMgOezLHBYyTh+k=
X-Received: by 2002:a5d:5888:0:b0:487:1ac0:32af with SMTP id ffacd0b85a97d-4d1ec91ac4cmr3015703f8f.51.1796381604293;
        Fri, 04 Dec 2026 02:53:24 -0800 (PST)
Received: from [192.168.1.22] ([83.231.69.9])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4d173ab8d22sm4702788f8f.39.2026.12.04.02.53.21
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Fri, 04 Dec 2026 02:53:23 -0800 (PST)
Message-ID: <00d8de05-5a7e-4cd6-8859-35df8436e138@gmail.com>
Date: Fri, 4 Dec 2026 11:53:20 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v2 12/35] mm/hugetlb: fix truncated copy result in
 UFFDIO_COPY
To: "David Hildenbrand (Arm)" <david@kernel.org>,
 Muchun Song <muchun.song@linux.dev>, Oscar Salvador <osalvador@kernel.org>,
 Andrew Morton <akpm@linux-foundation.org>, Hongfu Li <lihongfu@kylinos.cn>,
 Jinmeng Zhou <jinmengzhou22@gmail.com>, Mina Almasry
 <almasrymina@google.com>, Davidlohr Bueso <dave@stgolabs.net>,
 Naoya Horiguchi <nao.horiguchi@gmail.com>,
 "Liam R. Howlett" <liam@infradead.org>, Vlastimil Babka <vbabka@kernel.org>,
 Mike Rapoport <rppt@kernel.org>, Michal Hocko <mhocko@suse.com>,
 Jonathan Corbet <corbet@lwn.net>, Shuah Khan <skhan@linuxfoundation.org>,
 Randy Dunlap <rdunlap@infradead.org>,
 Vivek Kasireddy <vivek.kasireddy@intel.com>, Mel Gorman <mgorman@suse.de>,
 Hugh Dickins <hughd@google.com>, Baolin Wang
 <baolin.wang@linux.alibaba.com>, Dave Airlie <airlied@redhat.com>,
 Jason Gunthorpe <jgg@ziepe.ca>, Andy Whitcroft <apw@canonical.com>,
 Roman Gushchin <roman.gushchin@linux.dev>, Barry Song <baohua@kernel.org>,
 Andrea Arcangeli <aarcange@redhat.com>, Lorenzo Stoakes <ljs@kernel.org>,
 Suren Baghdasaryan <surenb@google.com>, Shakeel Butt
 <shakeel.butt@linux.dev>, Pedro Falcato <pfalcato@suse.de>,
 Jann Horn <jannh@google.com>, Guillaume Morin <guillaume@morinfr.org>,
 Yang Shi <shy828301@gmail.com>, James Houghton <jthoughton@google.com>,
 Rik van Riel <riel@surriel.com>, Harry Yoo <harry@kernel.org>,
 Lance Yang <lance.yang@linux.dev>, Axel Rasmussen
 <axelrasmussen@google.com>, Peter Xu <peterx@redhat.com>,
 Sasha Levin <sashal@kernel.org>, Kiryl Shutsemau <kas@kernel.org>,
 Christian Brauner <brauner@kernel.org>,
 "Steven Rostedt (Google)" <rostedt@goodmis.org>,
 Hongbo Li <lihongbo22@huawei.com>, Gregory Price <gourry@gourry.net>,
 Zi Yan <ziy@nvidia.com>, Joshua Hahn <joshua.hahnjy@gmail.com>,
 Rakie Kim <rakie.kim@sk.com>, Ying Huang <ying.huang@linux.alibaba.com>,
 Matthew Brost <matthew.brost@intel.com>, Byungchul Park <byungchul@sk.com>,
 Alistair Popple <apopple@nvidia.com>, Andi Kleen <ak@linux.intel.com>,
 David Rientjes <rientjes@google.com>, Joern Engel <joern@lazybastard.org>,
 "Aneesh Kumar K.V" <aneesh.kumar@kernel.org>
Cc: linux-mm@kvack.org, linux-doc@vger.kernel.org,
 Gerd Hoffmann <kraxel@redhat.com>, linux-kernel@vger.kernel.org,
 linux-fsdevel@vger.kernel.org, Johannes Weiner <hannes@cmpxchg.org>,
 Chris Mason <mason@kernel.org>, Jiaqi Yan <jiaqiyan@google.com>,
 stable@vger.kernel.org
References: <20261203-hugetlb_fixes_2-v2-0-9bbeabb555d2@kernel.org>
 <20261203-hugetlb_fixes_2-v2-12-9bbeabb555d2@kernel.org>
Content-Language: en-US
From: "Jose A. Perez de Azpillaga" <azpijr@gmail.com>
In-Reply-To: <20261203-hugetlb_fixes_2-v2-12-9bbeabb555d2@kernel.org>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Rspamd-Server: rspam05
X-Rspamd-Queue-Id: A6B4A1C0008
X-Rspam-User:
X-Stat-Signature: ihr4a7cmyqhrbmz6qy5nesanxd9wq8wf
X-Spam-Status: No, score=-8.5 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FORGED_GMAIL_RCVD,FREEMAIL_FORGED_FROMDOMAIN,
	FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,USER_AGENT_SANE_1
	autolearn=ham autolearn_force=no version=4.0.1
X-HE-Tag: 1796381605-116651
X-HE-Meta: U2FsdGVkX1/6NGTOkd+t4JticmwmlzphfvTT8kYsb6OohxQK6+Z4J18L2VK6Lxys79/DxDA/Gn+KZMh6/j+5kbMeRYwzLo7UhY02UfJUsrrB/NnXJiaF5wKHMbbcZ7bljWVEgatIKuoHX4AAS/rg2xmIgcURAuye0tNdnevKjLhLbx1RHs1yNch8M79o2QJNm0A1ZqRv9qZffYGgKet4ploLTcdAFvmZ7qLWmeaFHFo64V5LTFe3oIrkT2Gvc+FL1HOlsC37l7fxLmMk/bvZ/LoV5+6S8UQV/NWYC3SsPisS1DcQ9HSlKUvi/9QoiglkJhsnpTVjcYyqPK2qQA1gfSJPzPXKPpb4gy40Rido0ZnMfRwK6wN9+Hkg0+bltlRo3ClTJQEXKi+QXRKLfw4gD3oD2HN2wkKEN9uA3akb/Rhe8NgkjKj2vs6oy2m+lZpWcpRVEAj3OGu8+OWTOHKqDn5g4gpt5ki8T/Sn+T2h7J8TNf8cLUwK816YPR9qyXhdcFCm/BRigJ+SK4bx2y3bI56LY2qLlsxsfyT6GHDs7RqPHMzozYADUldXqQpc9XxE+UuGkh/oOy6ZiRPrjD0WUvTWoxRNWpamIvs3M8Hi9IcMujrXuQF8PNn9msHt5fsCxRRqhJ7wyZu139dcgvPXaqQxCbGLBRUJZVOiqIw/xL7SAUiMnhA+jBKfMJ/SZAyOtvWHPYeOXrG/K7qclDoPuSgOda5cb/qJFUyzqUdAoV2S/MXm+gdl2z+gFCWmk/+VWzg1+TnwNFBWqEYnVS7O3gmD17PJkeyYlzkDdVM5F0OY+zsHUoIv2r0A7sHfBmIqinzfl6kr8OPreDw9DNW8YoTXuQuPOoudiFg915v+9q+nTmxvJXH05KkDfvAhL5jzUcTmpHInM3fQSVCMc4wb8m6SKpvHT82rJ6TWHpIUkyiT2BrXA99MFW7R14krKfKmkXcwu1BgBbBHJbIw/so
 VTQwfxPP
 xmXJNy4faxne4CyLlC8M9DQSd67Kqedt7AP/4Oum1YDSWDMKrffwENtenuNLNugQGOOFVtrC55njOMEB6v89M7J4sShrUDUPesaO4Bx8di2MjwzKNWqHEBJdg0emItkNGzq4Oyg4KLcrytHxjsvd2s2UaYRWQqOydNsGIaHGaAlL7QnR5OSqpobu5/Erp45UVOfPql3GyfNYWY3qPK3VDXExjKJ+cMJ50eE087stHauTB0hz6V9WgLrP1fyrjQtkRzJtGh54VAD5cj6RvhJZsGh4XFx1BJfjmqEyeYngAiShUyr5a8WjHMBiRugZg0jxRCFnW2dj3A6AeW0IPS32dldWB0t8Yj1Qqg7cPqHZ91exnHiErMjZZnhorYQWqHf+p7Li/Cbyfk2b82/2dkbEK1AgKs3OGDdP2DcxU7rXo+XkELapxklGoxP6HFk1X0h4c1ULVJcbNbI5uejd6tKDq5PKbFaUggLXIYFdZEXwYNbVgplDZlxt7MV07O6/GnAqLo36/5H357pXehd4TRky8R3xuV4VvM+HKDgJYp8gICfde5pDDmHsB2j6IkYVYakLTXFZC53yOagpFGuVuZEMGmQXNKn3OatxxI5pC5Q7OfkKIA+vimT+7Yw64kUV8lcv3bocjTrlX8Kepuk32h9TZPk8Yt+HC8hpZgpmlLJWWkDax0i90v8Is3SpWvmgFwYyI/ZUKHkWoW1P3Tu/fFCcQA8D/8pM6EnmrN6vt3MVfKxePkhc/dfC3ITt9XvaSBzDEH9zTCryKV2Xtw9oNqlGYRerTyJ2KqH6ASmPBjvbMFvdfUdppS8UAaJ0pjFHtVd44LdBv
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 12/3/26 12:37 PM, David Hildenbrand (Arm) wrote:
> From: Chris Mason <mason@kernel.org>
> 
> Folios that span more bytes than can fit into an unsigned integer (e.g.,
> 16 GiB folios on arm64) are problematic with UFFDIO_COPY: the result
> from copy_folio_from_user() can be truncated, possibly indicating
> success instead of an error.
> 
> We will then continue with the folio that has stale data, and make it
> accessible to user space.
> 
> For example, if copy_folio_from_user() fails such that the number of
> bytes not copied is a multiple of 4 GiB, we'll get an effective ret ==
> 0.
> 
> Let's fix it by simply testing the return value directly.
> 
> This has medium urgency, as it's an information leak.
> 
> Fixes: 8fb5debc5fcd ("userfaultfd: hugetlbfs: add hugetlb_mcopy_atomic_pte for userfaultfd support")
> Cc: stable@vger.kernel.org
> Signed-off-by: Chris Mason <mason@kernel.org>
> [ david: cleanup code and description ]
> Reviewed-by: Muchun Song (ByteDance) <muchun.song@linux.dev>
> Reviewed-by: Oscar Salvador (SUSE) <osalvador@kernel.org>
> Reviewed-by: Hongfu Li <lihongfu@kylinos.cn>
> Signed-off-by: David Hildenbrand (Arm) <david@kernel.org>

LGTM:

Reviewed-by: Jose A. Perez de Azpillaga <azpijr@gmail.com>

-- 
cheers,
jose a. p-a

