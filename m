Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 4BCFE606A6BF
	for <linux-mm@archiver.kernel.org>; Tue, 15 Dec 2026 21:48:06 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gourry.net header.i=@gourry.net header.a=rsa-sha256 header.s=google header.b=NaQ1qhKe
Received: by kanga.kvack.org (Postfix)
	id CD2716B05B1; Tue, 15 Dec 2026 16:48:03 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id CA9A16B05B3; Tue, 15 Dec 2026 16:48:03 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id BBF096B05B4; Tue, 15 Dec 2026 16:48:03 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0017.hostedemail.com [216.40.44.17])
	by kanga.kvack.org (Postfix) with ESMTP id 8BA236B05B1
	for <linux-mm@kvack.org>; Tue, 15 Dec 2026 16:48:03 -0500 (EST)
Received: from smtpin12.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay01.hostedemail.com (Postfix) with ESMTP id 1801A1C49B8
	for <linux-mm@kvack.org>; Tue, 15 Dec 2026 21:48:03 +0000 (UTC)
X-FDA: 85547555646.12.196D319
Received: from mail-qk1-f180.google.com (mail-qk1-f180.google.com [209.85.222.180])
	by imf26.hostedemail.com (Postfix) with ESMTP id 17B2914000F
	for <linux-mm@kvack.org>; Tue, 15 Dec 2026 21:48:00 +0000 (UTC)
Authentication-Results: imf26.hostedemail.com;
	dkim=pass header.d=gourry.net header.s=google header.b=NaQ1qhKe;
	spf=pass (imf26.hostedemail.com: domain of gourry@gourry.net designates 209.85.222.180 as permitted sender) smtp.mailfrom=gourry@gourry.net;
	dmarc=none
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1797371281;
	b=cCM3W1PaHGQGhT0CpqScG8SVR8spWGFdT1oTs6KZ4QOs+RDERGfclQsrof3TMbd442G1tQ
	dOxvpecjlEn3Y9LVauCQLN7h3GPcV+uecJoO3guGO5MFHmMajWu1H0V7knCGecapdFgRo4
	r9ziJ6IxJfaOXZXaFOOiFZ00qfdhdXI=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1797371281;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=iFUz6FqQzMB75xZ0WrHfr45iZNn5U2UrIOh0K27cGw4=;
	b=aFM/T84yiwr0Jozi7T3sPzdhW2QVGLS663QUmC3YfGTKuy5p9TS4mpdfjF0GUx5rEDU1A8
	Upc8y3dYwYs9alsdZYC3rbmilXiMM/3G7MsQ1IXoXhlCJHdJdvrVjujarVshKg3U5U/mwz
	AiLVhmHFDvxSXT8FnKE8Zw/dH3J5WQg=
ARC-Authentication-Results: i=1;
	imf26.hostedemail.com;
	dkim=pass header.d=gourry.net header.s=google header.b=NaQ1qhKe;
	spf=pass (imf26.hostedemail.com: domain of gourry@gourry.net designates 209.85.222.180 as permitted sender) smtp.mailfrom=gourry@gourry.net;
	dmarc=none
Received: by mail-qk1-f180.google.com with SMTP id af79cd13be357-94b0361b7cfso121771285a.3
        for <linux-mm@kvack.org>; Tue, 15 Dec 2026 13:48:00 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gourry.net; s=google; t=1797371280; x=1797976080; darn=kvack.org;
        h=message-id:date:references:in-reply-to:cc:to:from:subject
         :content-transfer-encoding:content-type:mime-version:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=iFUz6FqQzMB75xZ0WrHfr45iZNn5U2UrIOh0K27cGw4=;
        b=NaQ1qhKezJLSzGdZlC2cKNXl5BgliYFKuvxBI+iKI8IiBhs0ZruK2ZTEU+MoH3e36e
         vfnvWD27yltdbSoon7SF6cQRcji62E8zD9omgE8Bk4OOXxY1bzttJbDms6NE+4EqgpOM
         PMeOMTtRpTarCdDtVQd6N4Qx6GCCzcspPYbTqYwwjJyr+IKLF7uDzDF9DE4H9cVAtv/L
         5x38P7Scg3xDPrP+2SFms+XHkoeNeNZ27bb66geGk2JHWL7Pu6stTj7xCauCdzoFrgWB
         hPmUHVLSZKx5NN8TFEAvY+vZQLJ8ENXN5ACrll8HMuENSynyk4obdhJZSUDG531IDfEh
         Jojg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797371280; x=1797976080;
        h=message-id:date:references:in-reply-to:cc:to:from:subject
         :content-transfer-encoding:content-type:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=iFUz6FqQzMB75xZ0WrHfr45iZNn5U2UrIOh0K27cGw4=;
        b=nLwPZMJ3NsH+I6peDeLCS0z0QYVrHNSBvtsLJZiEZtsn31JSlKtLLR8OkU3u+Lg6tU
         PG2I3h/NeQymTYmOUnh0SF+nrL6MQMd6EmJzSew2Ko6uS9ONOp2sNTG1G3BT969Bs7xL
         YZ5Oc6ajLQldz7EIF6z/yBj0ZFEjJMt2N3jKufoj7bDmOU8rI9pOCW5Y7L6zRjDg3uYO
         9Bxds5lspPJlyWNwi+kjJvLG1goj82zuG86lf7nuL8SvCNcf23LwdAimLW55HX7DFJB2
         wgsfgpQHvKH5bOBnmO4wesWEedr5OEHZq3SeSm1v2dhKz7phSZCDVF2bSfcWz7C4zzik
         IkEg==
X-Forwarded-Encrypted: i=1; AL+hErEVCY65y0f+qeigSr1XlM/VWMMTXXYg1nwLjm0b82jekBzYl9zqFDALk1MeZCsE+Vqt+GEzK8DsQQ==@kvack.org
X-Gm-Message-State: AB4q+uFVlUG5f8Y33q92tb+jz681t3dB/UcUAKgn4K78+A/udPvos/eh
	S+rpArvrp9OkqWJdIQEsQNpUoed4uCmFPRhXCA40kjBD2I2y6hukCEQ18ezOp65Pwhg=
X-Gm-Gg: AZFdTZf/bjyoorbWU6OX5E2wwh8l+KiVVETBC7Ac5nkUwvFvk28RZ/VXIJVjtTLVIJE
	lGCLDs+uKotFEapbqeXjDsmFm34AL5IOSXJet3oGryNJree+CKEpQk4VQlDvOUeIxzNs/0OXR3U
	+Qtg7MQJuB1SigY5J1X6/7EPwwLe6YjqPlfD6UJqtYphA6NJMNP/LNuTtUWTzCGoimrJQnZd3oV
	aMCW40Qu8SZJWhD67DNPBbaZSDe/30T3fSMI7xgYoBRQsiu45nZ7yYjZLrZrwslNhK15puGLN6f
	8Mg1+5rAkONWrkTIVqRLTT6Y0ZlPhxCUvAAQl8A7DGj/kxdiRRDMo0+cRBSAj8eQpt+2weWhAjB
	YG5grz57F5MibYmQ8UuTq7QULpjVk/jjWzvoDMTgBxhLqWXHBR477HNRJtTY7miLJeTr10dxoK1
	lPWe0NA4jnSFzWoa+EMsqicuF5UbHu6LGKoJRy67jOcGvYPrjPh5wU9xOooAOkpTDk7gUlivH3o
	1F2rUrRsvlMUzE76ZI5qeS7q0/Bn4r68XGYtTJASGWplNJvjeNShzMd6sM6LcnLOBC9uUCOq8Ck
	Juzs5gYfiD/i/83FA/yUbeT2NfR3Kp315asLDQKUUv0C5BH9h2tRgP2JRGt1ZhShxETRrNb6sP1
	7pTwU9eQt/NtBjYxJPqnoTHIaFpw=
X-Received: by 2002:a05:620a:a808:b0:94c:9152:66c2 with SMTP id af79cd13be357-94d49342b79mr84008885a.57.1797371280081;
        Tue, 15 Dec 2026 13:48:00 -0800 (PST)
Received: from [192.168.50.27] (pool-71-191-145-202.washdc.fios.verizon.net. [71.191.145.202])
        by smtp.gmail.com with ESMTPSA id af79cd13be357-94d3e554883sm41593685a.18.2026.12.15.13.47.59
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 15 Dec 2026 13:47:59 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Subject: Re: [PATCH 4/4] fs/proc/task_mmu: do not read young/dirty bits of
 non-present PMDs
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
 Sashiko <sashiko-bot@kernel.org>
In-Reply-To: <20261215-sashiko-bug-fixups-v1-4-8973fe8293d6@kernel.org>
References: <20261215-sashiko-bug-fixups-v1-0-8973fe8293d6@kernel.org>
 <20261215-sashiko-bug-fixups-v1-4-8973fe8293d6@kernel.org>
Date: Tue, 15 Dec 2026 16:47:58 -0500
Message-Id: <179737127894.1830275.15131915959803548290.b4-reply@b4>
X-Mailer: b4 0.17-dev
X-Rspam-User:
X-Rspamd-Queue-Id: 17B2914000F
X-Rspamd-Server: rspam03
X-Stat-Signature: co8xmff5zju9przaf6mbmhkuozt56d4x
X-Spam-Status: No, score=-14.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,
	USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-HE-Tag: 1797371280-433854
X-HE-Meta: U2FsdGVkX1+bSiKHtOQkJoLEAhYh64EXzm7XtISdFVxSasdtdEjGPDXYcFE3ufm0cwAj/DHxmatTFgaH1P8WHP1etNg0j94drZFvvbepO5Wh4Rd0v0AkjCAwH7i3z2Fy2R9J2g/W8EsORb0mrVF8l0/lEnZnrLbXjIYKK7nESnVDEO+F8r+0SadVSCsbs7G3WnU62oR7lQPC4G8zJKJ4oBBuLaBDoSHrMZyluGV4nkI3zDIEpFd01+0h+GvG+3Z1lCmoXEQvpjGGFyGCoLj9r34+UKSXX9c06F2d3DcRj4COJ5G9hbIUu3rr7+yx18ocgBcIN3jHY7rbRIIx9IzEKgBCyqprU5UL0uUsRh49Ri7LJ0J7OM9s4xLiP1G2XMyIgBmrcbRCfXgC1dayxsqQBAyDO75kogez7xHMTRN5b/qMNyWx8xL21I9Ah/ZSjGHbuyzwxUOSpghk01Vcl5H29ERkTTJ8P3+IthX8X9TYPstEEV6dhRn97mF+2VmPo3oFR5t0XuJW0MKQR4NtLz3Tux889vxIdX/tt90LDyF8w/GgUWqQY6PrkyiWlUJ+Lx/7l01EGSuinrxTAZB72dfxN3SLhhmqj9NLzXfagvrp5OqhCIBFZwppJM1LdmhZtCrPDI+kFoC/Mm59vSeC0vvunWqXowDRnrQ7+QtfmFLkjcRxClT0EVLAnZ98QqmsJuK4OLujAuB1tL7+qXDK50bI8bdG9LslkOQ4gtIeop5tG4A2UDLEhgo07lCPnCfqWkZXwbVxqSs1D4FSA02a0ZyfNeQKO/zeTFiGn6ebwZ0+ssbr36IN3+kMmECKjbWX/dyjwjNRM/UNoCIyFMKlAXZw5hUqdmCtUK+gd4L+jaRz0xS03XFCW4oNWWEMLUKMNhexfa9VJBRsXdLec0wAgbOAFlTU7Y0BnCxfqrWj2fXAlSHvlyfmUGF96zpD7oUgWEh3M0jBrjul/J1KiT0XPP0
 N5OL5GNR
 pAx1KLPE42UJxMuveKqNGAXlEzx7nBBpEEaipLlIbozCgo+M05gSzUySrHRK43/VoLxvg9RimJkAl0BuAnsr1HAR8dtdR05q+UUGbzkylieOfl4i8I28++pzCHixThpTnp0HVMDDZKjVhbFM9/Pa3XVi4kVtwA2d5Nf6r81+zxLG1FbWfINCsOdKfXcxJmewgC+IiPCeGbdOTop7pqFkMAcfw+aYUH+2H5oby5ZFA8DvINlfXs8fbcN///PskmUioXHSQkfMQWQosbsmOAVdiXTdfT9Ev/ARKBDAQa28tGzkZ2NdnZbLobjkkn1qK8FE846GnqhJpK1otSDHxNQP+gtsK6Th5JMAU5xUo5GWiCah1qYT9Ko/25kNGegv87QhQopuEk1aeh4wSG3+s6ksEEImY/vOM8G6yTmp9OxFRE0WCWlH3KdJmiXuRieNXWRNJ9drmbBuHqDp58+mf6jDWedMQRLz1eQVR16OZ9d5Rfh/ZWGkzUPWBhe1NuNK/51TmFZe2UAmQcSREQijaPhmiVKdxHA6T4CVrClkL0Lcmfx6IbH0nYgyr3qpq3oSEl7qjQl8MEarvFbyLGJTIr6Gb1GP4jqQScbt+O7P4KojGuHIZW1VZX6G/ONgw2dr6ry7YctTHi6J05ac6mn0=
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 2026-12-15 14:22 +0000, Lorenzo Stoakes (ARM) wrote:
> smaps_pmd_entry() handles both present huge PMD entries and non-present
> ones such as migration entries, but invokes pmd_young() and pmd_dirty()
> unconditionally.
> 
> For a non-present entry these bits are not meaningful, so the referenced,
> dirty and lazyfree statistics reported in /proc/$pid/smaps[_rollup] may be
> incorrect.
> 
> Fix this by only reading these bits if the entry is present, as
> smaps_pte_entry() already does.
> 
> Reported-by: Sashiko <sashiko-bot@kernel.org>
> Fixes: c94b6923fa0a ("/proc/PID/smaps: Add PMD migration entry parsing")
> Signed-off-by: Lorenzo Stoakes (ARM) <ljs@kernel.org>

Tested-by: Gregory Price (Meta) <gourry@gourry.net>
Reviewed-by: Gregory Price (Meta) <gourry@gourry.net>

-- 
Gregory Price (Meta) <gourry@gourry.net>

