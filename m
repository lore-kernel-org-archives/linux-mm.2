Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id B0B39606A31D
	for <linux-mm@archiver.kernel.org>; Tue, 15 Dec 2026 23:10:46 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gourry.net header.i=@gourry.net header.a=rsa-sha256 header.s=google header.b=sCvfmI98
Received: by kanga.kvack.org (Postfix)
	id C9E3D6B05B4; Tue, 15 Dec 2026 18:10:45 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id C75A76B05B5; Tue, 15 Dec 2026 18:10:45 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id B64EA6B05B6; Tue, 15 Dec 2026 18:10:45 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0011.hostedemail.com [216.40.44.11])
	by kanga.kvack.org (Postfix) with ESMTP id 8E8C96B05B4
	for <linux-mm@kvack.org>; Tue, 15 Dec 2026 18:10:45 -0500 (EST)
Received: from smtpin18.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay05.hostedemail.com (Postfix) with ESMTP id 25B4D40DA8
	for <linux-mm@kvack.org>; Tue, 15 Dec 2026 23:10:45 +0000 (UTC)
X-FDA: 85547764050.18.88BC955
Received: from mail-qv1-f47.google.com (mail-qv1-f47.google.com [209.85.219.47])
	by imf28.hostedemail.com (Postfix) with ESMTP id 45733C000D
	for <linux-mm@kvack.org>; Tue, 15 Dec 2026 23:10:43 +0000 (UTC)
Authentication-Results: imf28.hostedemail.com;
	dkim=pass header.d=gourry.net header.s=google header.b=sCvfmI98;
	dmarc=none;
	spf=pass (imf28.hostedemail.com: domain of gourry@gourry.net designates 209.85.219.47 as permitted sender) smtp.mailfrom=gourry@gourry.net
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1797376243;
	b=i8kc48PSxoA33aLb3G1ULaHByjIieWyECdjUlWpFvxVZcD20iIUqm06hUNBnKfZNkkMftK
	UXobhyp0tWzDZQvCU5+uBRftiTCv00y0BPXNLND4udkB/wgfX8vv9BrHrrKO8VcxexFuBr
	Frd+LN6+cViPE0NbHT2CzJ9rVQ03PgQ=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1797376243;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=YuOoJ3jrhHVtnrivqhB5SpM0iVg7bCpDR6z2mGuVI24=;
	b=q6bOG/GJBtKY/rbZpUVrEh11wKpPowWRyi3JYhIkwof4nxzYU1DK/eguMqqYixXseR3SUr
	Bo2w9cW+R9CEaIjYt/5MvyOTeCcQjdk4vP/tTZfsSrGOKQIzAUPZjzHwNG2NfN6lE30jpY
	7HBWgd8PMSpFTOCV4/ekEaas3qeKiXQ=
ARC-Authentication-Results: i=1;
	imf28.hostedemail.com;
	dkim=pass header.d=gourry.net header.s=google header.b=sCvfmI98;
	dmarc=none;
	spf=pass (imf28.hostedemail.com: domain of gourry@gourry.net designates 209.85.219.47 as permitted sender) smtp.mailfrom=gourry@gourry.net
Received: by mail-qv1-f47.google.com with SMTP id 6a1803df08f44-9215934a14cso11859076d6.0
        for <linux-mm@kvack.org>; Tue, 15 Dec 2026 15:10:43 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gourry.net; s=google; t=1797376242; x=1797981042; darn=kvack.org;
        h=message-id:date:references:in-reply-to:cc:to:from:subject
         :content-transfer-encoding:content-type:mime-version:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=YuOoJ3jrhHVtnrivqhB5SpM0iVg7bCpDR6z2mGuVI24=;
        b=sCvfmI98WiPxfejrFkwAnhXkbJ88tgrZO3Vr6xs4JPk2kR9RlVTE16cKt1KWkeGSRy
         IbaZ0m0z5aHO6tZG05M9wJ4dAx5s6pkyIwsSIHjGlOCDJ2KufpxzVzHQQ+w3y+4KBior
         dA635fDGHzAjxl2wcT7VGurr34/s08JMEWnFaj9FxuwR32TbBQu3uwbmrb0Yz7l+NL+S
         2gJIxYkuZ17EVOItCSTMS+YaNc5FQP/KBQlM1ZXrEqRJyu4g/yLH9yplXxuKkobRi1XQ
         hoe9iVnYDl3kkMjCs7qSk7Mclo9/LCdvdSLgvmYgf52IfQo3Hx+16V6zO2kpwbfTS5zq
         ovmQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797376242; x=1797981042;
        h=message-id:date:references:in-reply-to:cc:to:from:subject
         :content-transfer-encoding:content-type:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=YuOoJ3jrhHVtnrivqhB5SpM0iVg7bCpDR6z2mGuVI24=;
        b=fMq4dfhopBJx2XFN69MHvJ4Db32aAveKVk/g980cz0471CbOxdwx3sweHezdm/uftp
         SfeUWbyM8yjyu+bhtD5PQoeNZrSrScKNjHFC1FRg637yLF39dG8jvTtnpQo3Gycu8Mdz
         Ccw2aXWaB1oi75hGhN/RF+acVw/WHbLKN4Up0nyRpQ+1cpONRATJmtu6Rc6duEGgccmm
         gaJb/c+TqFE1w27uDnjtPLfStNHmsCsG5nUqlNJQh7leiHlxhN553nDWr5reAs5+hAHq
         QtIBqXwmx4WsJR5V76WmjPFgi5Ee17SlCAWc8IDC3MS/OkOWzALbEtLUT3DILF2tR521
         yp6w==
X-Forwarded-Encrypted: i=1; AL+hErHlYf7fBuQshL1quNxorZlp4pia58begXZVS4OKQAfiT4UQgYDzwrVxFHiJfD3WSz0uRY/sW0FZxQ==@kvack.org
X-Gm-Message-State: AB4q+uFnQ+efk2Y02hTVA3H9vp5wOjFL4UnwSj8obUjZjOtuwc4OmwX/
	+zJxDvgwd0INmQ7W1GLFW8IMh6/QkrCmgITKhLnYPUzmY7bcSzk4m1cRAATUTB/7/2I=
X-Gm-Gg: AZFdTZe9NqrhXD8yb+fS87Iyhn5Ier8iBmI15MaBwWgoE464gKaWUqmmswJYXOW+bPB
	k+kqhocAFZHg1cropZ6DilW3V8ci3tSHrashqx5oapL+HTrjNuFvyImFFPBh17M51dVaNVHOe+3
	gDqhSJJoXkMTVZwAruUT3lADbvO9uiEnADP5Yn/1XCp9QI+mbJIC4HjKdF6PHt9OCiKCl0gfxyC
	7Mqn1yaG4EwXRopQD2MF84NJjFQJuAFNTaAvP74SUAaud7FC7/YPtOPChyL5qJ6t6jppb855voY
	5IZMkx/XgM5YyOFT+LKYT8mFcOSDPvuVUSzjN9ZoS+dOy6/Uwp8uaJ7dWuh/izdimQ7HAfAePdS
	19JT+1T35WXTO+5+i45wAJZZDTlYquw7lWDJf+4dUIn+WoNxbzX00isCquzFoeuvrywuA3ZuId3
	OAqWT5miRbbu+AduDISPBAxoJ5NF3ZSco3+Eu6nlQKYDJ9XcBfvLvsRckLuM0g88axnS9nJGnZu
	n9rU0xcncwYx0lXNZrs5htYL+AihDVkdStqXzfU1gy1GluDKxVPWpZNnk2eElrEI8G3kjTwM/CN
	Bz9y5csjryjqr9UQ2b0WI+fIDaVWsG0CoX/QqrdiDiHLKawi8TGWR0gIYXfccjr5n7gEZpHCGpp
	nS8NMAw==
X-Received: by 2002:a05:6214:46a0:b0:921:5577:a429 with SMTP id 6a1803df08f44-924364b1a28mr11177726d6.6.1797376242190;
        Tue, 15 Dec 2026 15:10:42 -0800 (PST)
Received: from [192.168.50.27] (pool-71-191-145-202.washdc.fios.verizon.net. [71.191.145.202])
        by smtp.gmail.com with ESMTPSA id 6a1803df08f44-924355be14csm5650586d6.3.2026.12.15.15.10.41
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 15 Dec 2026 15:10:41 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Subject: Re: [PATCH 1/4] mm: support PFN remap mmap actions on nommu
From: "Gregory Price (Meta)" <gourry@gourry.net>
To: "Lorenzo Stoakes (ARM)" <ljs@kernel.org>
Cc: David Hildenbrand <david@kernel.org>, 
 "Liam R. Howlett" <liam@infradead.org>, Vlastimil Babka <vbabka@kernel.org>, 
 Mike Rapoport <rppt@kernel.org>, Michal Hocko <mhocko@suse.com>, 
 Andrew Morton <akpm@linux-foundation.org>, Jason Gunthorpe <jgg@ziepe.ca>, 
 Suren Baghdasaryan <surenb@google.com>, 
 Shakeel Butt <shakeel.butt@linux.dev>, Pedro Falcato <pfalcato@suse.de>, 
 Jann Horn <jannh@google.com>, James Houghton <jthoughton@google.com>, 
 Peter Xu <peterx@redhat.com>, 
 =?utf-8?q?Micha=C5=82_Miros=C5=82aw?= <mirq-linux@rere.qmqm.pl>, 
 Muhammad Usama Anjum <usama.anjum@arm.com>, Arnd Bergmann <arnd@arndb.de>, 
 Andrei Vagin <avagin@gmail.com>, Stephen Rothwell <sfr@canb.auug.org.au>, 
 Kiryl Shutsemau <kas@kernel.org>, Zi Yan <ziy@nvidia.com>, 
 Ying Huang <huang.ying.caritas@gmail.com>, linux-mm@kvack.org, 
 linux-kernel@vger.kernel.org, linux-fsdevel@vger.kernel.org, 
 Sashiko <sashiko-bot@kernel.org>, stable@vger.kernel.org
In-Reply-To: <20261215-sashiko-bug-fixups-v1-1-8973fe8293d6@kernel.org>
References: <20261215-sashiko-bug-fixups-v1-0-8973fe8293d6@kernel.org>
 <20261215-sashiko-bug-fixups-v1-1-8973fe8293d6@kernel.org>
Date: Tue, 15 Dec 2026 18:10:41 -0500
Message-Id: <179737624109.1830275.8748936692473404601.b4-reply@b4>
X-Mailer: b4 0.17-dev
X-Rspamd-Server: rspam04
X-Rspam-User:
X-Rspamd-Queue-Id: 45733C000D
X-Stat-Signature: kccrbrq63wjhzcd46qnxxmu3nxs5bznd
X-Spam-Status: No, score=-14.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,
	USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-HE-Tag: 1797376243-373384
X-HE-Meta: U2FsdGVkX18q6mAA9+pIZ0FREWUcC43h/rDuzA8a4Pt9z0fqt0kbt90xlVx/liS7mL9lUIWB1XgLJZtFBY3Hz5jfiwsQWmctiZe0hBL7x1ZzJup2dG/0C3QwQAXY5pC+846zdrDsXt+/l8CpP/et0G21yltBRtivAPjBSRiF/QFlkuyxD5a/iTYUiyFwvVHPR7bVv8pQSdRiurelopoQUdGNpM50dspWQ01yrd60Infj8l8N6sxBS/POZm6rFVHfrjcjqB1szAoupsjOouQolH2zSFje+DdB8QLDvcOu2rpFri0eE6/jI7lAuSE7KEYX6rHZ8zSC3/isOHhYSsNPrM0QGVRsIIHFszwIAKCTBQpH1zJZpQ5pgikXxWS/YTrXuFDpswUkkHEUjWJOGwUWwe8arNP5lAjM7seSEYYCUcjecOzvNZNqX8jtOqyO39+4iPQU3G7Wj1RdLWQumLcVpoqe1XOEElmOIVXuH8hMsNrbpJOjDC8kScYrZoIHk4eOJpoR9Hb0Hb+P2hSVH+9f4rX2Im9GJo5c8/Js/hQd+bDFO/Br3vZeGnZDq/vLF9TgHUycx52H3d730ECZhn6ok0Hma4s1L23WRYbLx5cpcqDoCKszql9CoX2tHqLkoIt4w8X0RzRCOVD9U6A58lJtj8Ca1yxl6T7a9x6RsKFFWcLHrjtNjTVGBdx+fTb0AqOV90tOrC1cXu/gp1+3SABm+tpsyDDrqNSD5lUP7VlzylW8Um/Ib/FEMEpxHiLCOxwRhrzWrFnm64jkVxDL2NOfmMQZ6HRAG3h8zhVjM65OiSeroEl3KUfnByvmHkhAAx0GXNDXab/xelJ5dq4NSOpCTnNwKzNkyYtuuOZhKWzgdcuZERz5Xk5HFf09vYkIhTQJnwl/1BLo98YuczNKj4+eXmDhuvAx8GpuxIzRDX4T4+fy/kjZxyHV+g/fuA9xsjrt7gG3kTczpnB8q/e2htv
 z1v9YBIv
 Grt1WRQoBqf4IfLUGMTXH1+wB0Tc4b8E4huiZE5W0mL1lOXEJCuqNTESPO+26yKw1xbSdiaCCw0W+DzU4yD5RWV00hwBXUFDxG7TH1D10mmspAIHmqbra7Vtxv9s2ydaEnjDhHR7NM4ShFFb/aCLLn5+20Qg4k3wuKSFnvcLn1gywEz/q+BnAOXc64f0J34S7AY9qLXbydedKd8uDXhITl77poK8QYkZH8JDev/Rm4IQi+YousuluMv8Qqauh+QzKlHJpKh9DnmqFAO+p6Gd26JenKipCWvznuNnvuJ9qYS5+1MV+/OegOkXQrN+s9S3xemR4uAX72eNyATpv1XCgPTlR4+rFv//wBg+4YnfPUD09QYd6hcRw46fPu/OWJysWXa3HBOU2VTRZAVYyXXl6cR/FYryGBHGbtZK/pkx8XM7VofYIf1JXhZgLrQvD+K/YrfywVZJMrPHf3P8sXRjEIuFmPOUtibB/8yKGGwciOiA+CuX+JYDSpbZF4wnno7IpYfPUf503ewlPTWfiCixKoXR9orYCU4vWdYwuCUBhZTT1x+e0oe6WyxCkIiMKQr+gNERd95kMZvopawdRS/S2wS/Lgg==
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 2026-12-15 14:22 +0000, Lorenzo Stoakes (ARM) wrote:
> Commit ab04945f91bc ("mm: update mem char driver to use mmap_prepare")
> converted /dev/mem to specify a PFN remap mmap action rather than invoking
> remap_pfn_range() directly.
> 
> However, on nommu, mmap_action_prepare() and mmap_action_complete() treat
> PFN remap actions as unsupported, issuing a warning and failing the mapping
> with -EINVAL.
> 
> This is despite nommu providing remap_pfn_range(), which simply checks that
> the address matches the PFN and sets the appropriate VMA flags.
> 
> As a result, mmap() of /dev/mem on nommu, which previously worked, now
> fails.
> 
> Fix this by having the nommu mmap action handlers invoke remap_pfn_range()
> and io_remap_pfn_range() for these actions.
> 
> Reported-by: Sashiko <sashiko-bot@kernel.org>
> Fixes: ab04945f91bc ("mm: update mem char driver to use mmap_prepare")
> Cc: stable@vger.kernel.org
> Signed-off-by: Lorenzo Stoakes (ARM) <ljs@kernel.org>

Tested-by: Gregory Price (Meta) <gourry@gourry.net>
Reviewed-by: Gregory Price (Meta) <gourry@gourry.net>

-- 
Gregory Price (Meta) <gourry@gourry.net>

