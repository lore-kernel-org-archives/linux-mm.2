Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 5C15D606A326
	for <linux-mm@archiver.kernel.org>; Tue, 15 Dec 2026 15:59:37 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=cI4s0TR/
Received: by kanga.kvack.org (Postfix)
	id 380DC6B05B2; Tue, 15 Dec 2026 10:59:36 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 330CA6B05B3; Tue, 15 Dec 2026 10:59:36 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 2200D6B05B4; Tue, 15 Dec 2026 10:59:36 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0016.hostedemail.com [216.40.44.16])
	by kanga.kvack.org (Postfix) with ESMTP id B3BC06B05B2
	for <linux-mm@kvack.org>; Tue, 15 Dec 2026 10:59:35 -0500 (EST)
Received: from smtpin19.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay08.hostedemail.com (Postfix) with ESMTP id 4014B140723
	for <linux-mm@kvack.org>; Tue, 15 Dec 2026 15:59:35 +0000 (UTC)
X-FDA: 85546677510.19.DE1767B
Received: from mail-dy1-f176.google.com (mail-dy1-f176.google.com [74.125.82.176])
	by imf08.hostedemail.com (Postfix) with ESMTP id 5A013160016
	for <linux-mm@kvack.org>; Tue, 15 Dec 2026 15:59:33 +0000 (UTC)
Authentication-Results: imf08.hostedemail.com;
	dkim=pass header.d=gmail.com header.s=20260707 header.b="cI4s0TR/";
	spf=pass (imf08.hostedemail.com: domain of pedrodemargomes@gmail.com designates 74.125.82.176 as permitted sender) smtp.mailfrom=pedrodemargomes@gmail.com;
	dmarc=pass (policy=none) header.from=gmail.com
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1797350373;
	b=xS6LEfogVFfN6icsmKA7KMsiBXZTRt4525uu1H1o8LcIzBp8+akuiyaU70VzsOVMPZQ95d
	vjdHCRfhIuaYZcTJ3AKgh+5eKvOuWGfwNK0BbTFu3PPvK2V2+6kTcXNCTtABrDDPcLtzsQ
	yjAwMFlGWZ0mdes6/TJ0wV+KhsQGm4c=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1797350373;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=tuSwrZ61WglyUaXln+JMX4zbBC17O6W1FwOIa6/n4R4=;
	b=PDxNlPnrabi/F9dWQ30274UXf2FRVL42fXCV678KjqwaU39Yh0tMbQXlg15R0nSj6pxZu6
	psaLGylo/3YaifsyJqcTZEmds6epOdG5rVpdQWULiFN3nHNWr1Dw5zvRUXt+JcNF+1R/Pb
	7xctz5s1jFjdQ0PAqYD2WDWWpXJlmAI=
ARC-Authentication-Results: i=1;
	imf08.hostedemail.com;
	dkim=pass header.d=gmail.com header.s=20260707 header.b="cI4s0TR/";
	spf=pass (imf08.hostedemail.com: domain of pedrodemargomes@gmail.com designates 74.125.82.176 as permitted sender) smtp.mailfrom=pedrodemargomes@gmail.com;
	dmarc=pass (policy=none) header.from=gmail.com
Received: by mail-dy1-f176.google.com with SMTP id 5a478bee46e88-3874cf7625cso1257012eec.0
        for <linux-mm@kvack.org>; Tue, 15 Dec 2026 07:59:33 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797350372; x=1797955172; darn=kvack.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=tuSwrZ61WglyUaXln+JMX4zbBC17O6W1FwOIa6/n4R4=;
        b=cI4s0TR/61bXfXPgS7EgdGtvm7YtPpvnglEMYE7lPFl8xrcg/3t5V7d61MYMW2jxUt
         eaS1YDiUG1kD8dNx7yv0JkuF1neGljRCTJT3CIJhvBnJ5cMhrLhlEybN3ZCbemcxUc0G
         lm9OBq9J2Y47JIegqWljtZUSVCj2jQgkUMkP/oBqKSMTnp3kcQLOaOFsTwZnt2uqUprG
         DUDhd/7XZw12aYDs0D7zoIjevcvUa56iO9HfqmGi5PMvFP82uFIZBYwclzJPK//RTXut
         7BbgLXAe6Wrw/O44DIGV9bZtE001qHznvex2MLCtvYCHvhMg1bSrbYwAlYVti1uchpfx
         FjvQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797350372; x=1797955172;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=tuSwrZ61WglyUaXln+JMX4zbBC17O6W1FwOIa6/n4R4=;
        b=pdGrwsVBqx10WQWN6fpSMTeS++xxce4V5D3L1p8iiAZxcxx/tsz8hxTs0uNifwK17R
         HNYaKPlfsfuTxBi8mYOYBxwcbMklG6NKW1i/Sw5MBzr0D6k8B6DpL8rgy0F0evne04Xt
         U7jfcevzWbWm++aNJTOwcxOx0lsgQRjahlEg5AyNBA418bycYrezIOej0y1jXc3I5A/h
         bf73K5MSns7JY5KqCRPYTbd9j6Qcn7NGaQzXeqDDQ60Ul8hyuhuKYzJyeWuO0gOajKuw
         uVVVt72+x1bz8PuoqgY6X2RWfDU23n9hHQLo97w35OoNWmI4m3DDrjIuJBZ+LKMASTQp
         6Wyw==
X-Forwarded-Encrypted: i=1; AL+hErHIa277S32Tw/sFam2DhOw4om8jhgwvr1+znDAag91XZ+/LhV5L2hZs+ex2c5K7h7UV2IL2Aykj/g==@kvack.org
X-Gm-Message-State: AB4q+uHFMpOS1+txsfbSFIzIqia2z/6GSSkjCRIgaucAHf7JL8Wv7rZm
	RnLEId8k/g8X8W6+0QamgBj6P9a2ihWwIbqynNDSvvni0LRxPWDkMY2G
X-Gm-Gg: AZFdTZcuJlNZP6wzVCnO1pQ07yiG0z2B7TZQ9sRIc5YX1fbmpqYJBPEUd25oDM9q/LR
	edi4DUWD5Iv7XADY65zR4SjFBvR8wnfV87CVGTxIs4BoarCK/2Gi3yRBGG1m6jczlsbqcJqDrow
	A35TCcNCyaH0j5DuBLRQBulqhKSzwapEcfdyZHMzdrqQtrO7qS/RFdNgbfzfJO9DEW1snIdn7Wp
	gbOTj6POLCzXPblGR487xUtjiG1FNXn8ECaxcDCLCIPz8UPA69FD2KO8pqQqEe3XYERh7F5i59L
	xhGFFzudug8jDlaKtOuKLwVNIbumCwcgj8RmsWTQiTv59Jad1im5OQDZ4VcHmGsCSbtIPc2KC0m
	ilxeE7C+QghOIM6TKBd8RAvB6bOd2kJS4wxCwS9/q7yt2TiT6qGI1zn9P8MTqlvf95yGWmZHwdJ
	BboGw7U6TPuTWuiJhCIQiPve23SJat76621LTuHZNWPIu7BoRkD8/aiuYhuLVymVIHD+1eKW4Lh
	ZLLzb99wU7CZBLYsNzt6xPhwuuX16iWJ9dincYqewGljmKzUla6rm2UpzJgqz5Lth1hMXuaymub
	eyTnk2ZkYtI/+CqQt2S4n+OVV8+h8TpG0IuRYsmPkpGULVPSMnTbm3/4B50+Qr0=
X-Received: by 2002:a05:7300:80ce:b0:389:d38e:935 with SMTP id 5a478bee46e88-389fc964ccemr12073888eec.29.1797350371690;
        Tue, 15 Dec 2026 07:59:31 -0800 (PST)
Received: from fedora ([177.73.136.69])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38a419cdbf8sm5289434eec.6.2026.12.15.07.59.29
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 15 Dec 2026 07:59:31 -0800 (PST)
Date: Tue, 15 Dec 2026 12:59:26 -0300
From: Pedro Demarchi Gomes <pedrodemargomes@gmail.com>
To: xu.xin@linux.dev
Cc: david@kernel.org, akpm@linux-foundation.org, chengming.zhou@linux.dev, 
	linux-kernel@vger.kernel.org, linux-mm@kvack.org, deliran@verdict.gg
Subject: Re: [RFC PATCH] mm/ksm: use checksum to speed up page comparison
Message-ID: <ayFPL1YcNKscI7vK@fedora>
References: <89e64c5d-f317-413e-9fa3-9b7e0a7f0f5f@kernel.org>
 <20261214021439.204482-1-xu.xin@linux.dev>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline
In-Reply-To: <20261214021439.204482-1-xu.xin@linux.dev>
X-Rspam-User:
X-Rspamd-Server: rspam06
X-Rspamd-Queue-Id: 5A013160016
X-Stat-Signature: iufcunxhdkpr9j4iyuhc8n9jjmox689a
X-Spam-Status: No, score=-3.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS autolearn=no autolearn_force=no version=4.0.1
X-HE-Tag: 1797350373-722241
X-HE-Meta: U2FsdGVkX1/RxIyaaObNGaTWddhnP1UBEIad8Wm7I7PeM8+9mq9i/Q/bZBcE7hciAEOEIbou/m8Cg8+4nmdre/JceiUuISPSDXEg+yS/W8+1LDsOEzcd/M/rfA3qGiwJs5R0A5CBml+QIyYBRBJ9cMfXMUPTPBUYEc2LweKrADbPUiNHxaRo2riIH7xjV1wPD9C3TWl/76F7j2lJ/cR4MAE7Y7IP//HTyfWLDMYhwldWQqEapWNDvQBjI0lBhqgCgxlL2q1FtOySSyt24m3fqb5EB5UYEAvH5DpvEVdxsuVG3xlHAvGb5ll8Z8e2enTZVUgcfBavKNp27oPL1R5XT5KH0+YMoHHORGo9n89I7tddjUzOSyRIAlQ7Uw3ZMp0EVHTTvq5wWqwlclo1zp/tBQPwFmvGUzLw+Lwx+alRnKuv3b4r8t2s+x+reobeLak9cjBuAkDQXin5vW3AP4GXZ9D9oxc0KJmKXTez1ATcWg4jGOOnhuu4Bb18SgGOiGCxoAVrZ9o0bk/5WDIQPNImB0VStclDU/GHYAg2YV8ni9HBVMbBvjm37WHm/JRxYwwoAuGmWCNw5EJJQ5gJccf9ZJr50/Ic7wDJGyq9puRKfivMVl2LXmjVLs7XTA4eijX7BsrkWN/Y5TvLZ2k7+zuKFjDhUAzMqaOoaSiyz3wGaWzFJM0ARvV+XjYglZNICgyVByf5lp6MyBWJZ5/Zm38LSBocO0wuNT+0T+luMZmK53OsG/jUe8cIdXl5GyXMm7Hf8vwG79R4D9XDCy5+c0Q/K9eY+lE3jQR+5b8vMKWMFtgUUt+kWlu+cGWwTLn7TZv0lUZFEajhHvbR1B53R/duHMHfyzqXsfxoYJgrYn5X3JbAWZSA9j0uJOy10QZXE97uzCk1HGpeCWa0QViHRPcxuYKWddZh7Y9sLln0Cydjs8KcvmmhvQcVVnWSo4Wr7nM9GmkHYcHoP3yXosJNZx2
 jc96B1qC
 fgBIXKYQFHW/pKjPOxBzyttHYZGjBuzaoX0vo3c1pDUUd3lfkMFIud2g21YxXHAXwtgeBTFcJfUW501XaJYJvwc758klxnntTW6KMhHWVQZSVovawItkYndU1zw6yyi8neNcJXq8SNx57wCquoII6B+0qsOKwj6aBlSmLu/4FFg9Wj4I82oL61QQiUXUlVviqouQ4pvsVkbKhs76YFiS9eV/fpE5ctmI+bRsEKS6sLpIjIsPSyPsXMfMa/249EZfZ76WwVf9PcwyfiI/mJpH88mYuDJmdSYnXaGiwc2Z5OzpB0W+ZmP6XasZ1PdVAInPke8NxWA1dmjP6ma7FdCzUvJmgiGpigXia4tpe+6pd5hVxFkZpaH1mrSryhqiMQCtDpCv+E+aOy2TdVauImNQL276AyP5HCY7GtN4GYd6SeSJqfNBpUelOQlVKB6E3AgKTYfrmGvbZLQ5jfzBUyOgQZaA7PW1z+s1VwkZVkcGk8uvT2aL1ff67tr6q1MV9PSEZpf62Oqsk7RjXit3/5ZCSjGjC+Hphiqt4Y5aHdx4Dxp/CK7yXQbwk6YDr58gvOaCjaft2re9QyrlgobPilBpABR578UTubZJg+IZv1Do+E4YjSmY5k5GnjcWXUEa3upglPgK+BUYWJzY41Dc=
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Mon, Dec 14, 2026 at 10:14:39AM +0800, xu.xin@linux.dev wrote:
> > >>> Configuration:
> > >>>
> > >>> echo never >  /sys/kernel/mm/transparent_hugepage/enabled
> > >>> echo 1 >  /sys/kernel/mm/ksm/sleep_millisecs
> > >>> echo 100000 >  /sys/kernel/mm/ksm/pages_to_scan
> > >>
> > >> Given that the default is 100, and sleep_millisecs is 200 ... and it is known
> > >> that frequent scanning is harmful for performance, what is the real world impact
> > >> in common setups?
> > >>
> > >> IOW, do we even notice / care?
> > >>
> > > 
> > > As described in the KSM admin guide [1], the default values for pages_to_scan
> > > and sleep_millisecs are intended for demonstration purposes rather than
> > > production use.
> > 
> > Well, I argue that
> > 
> > 	echo 1 >  /sys/kernel/mm/ksm/sleep_millisecs
> > 	echo 100000 >  /sys/kernel/mm/ksm/pages_to_scan
> > 
> > is not for production use either?
> > 
> > > 
> > > At LPC 2023, Stefan Roesch described the use of KSM in a production workload at
> > > Meta [2] and presented optimizations such as Smart Scan and Advisor Mode, both
> > > of which have since been merged to reduce KSM's scanning overhead.
> > > 
> > > This RFC proposes a complementary optimization. KSM already computes a checksum
> > > for every scanned page to identify frequently changing pages and avoid
> > > unnecessary stable and unstable tree lookups. Reusing that checksum as an index
> > > into those trees can further reduce lookup costs, lowering CPU usage without
> > > changing KSM's behavior.
> > 
> > Yes, but the change is not completely trivial, so we better make sure that the
> > change is actually worth it in practice.
> 
> In our small embedded device use cases, we actually configure KSM in a similar way.
> The goal is to finish 2 full scan rounds as quickly as possible and then stop ksmd.
> On embedded devices, we generally don't want ksmd running continuously in the background;
> instead, we trigger it during specific windows (such as off-peak hours) and expect it to
> finish scanning rapidly (e.g., within 1 second). Therefore, this patch has strong
> practical value for us.
> 
> As for the patch itself, my main concern is whether the union overlap between the
> checksum field and struct list_head list is completely safe.
> 
> > pedro@fedora:~/tmp/linux$ pahole -C ksm_stable_node ./vmlinux
> > struct ksm_stable_node {
> > 	union {
> > 		struct {
> > 			struct rb_node node __attribute__((__aligned__(8))); /*     0    24 */
> > 			unsigned int checksum;           /*    24     4 */
> > 		} __attribute__((__aligned__(8))) __attribute__((__aligned__(8)));       /*     0    32 */
> > 		struct {
> > 			struct list_head * head;         /*     0     8 */
> > 			struct {
> > 				struct hlist_node hlist_dup; /*     8    16 */
> > 				struct list_head list;   /*    24    16 */
> > 			};                               /*     8    32 */
> > 		};                                       /*     0    40 */
> > 	} __attribute__((__aligned__(8)));               /*     0    40 */
> > 	struct hlist_head          hlist;                /*    40     8 */
> > 	union {
> > 		long unsigned int  kpfn;                 /*    48     8 */
> > 		long unsigned int  chain_prune_time;     /*    48     8 */
> > 	};                                               /*    48     8 */
> > 	int                        rmap_hlist_len;       /*    56     4 */
> > 	int                        nid;                  /*    60     4 */
> > 
> > 	/* size: 64, cachelines: 1, members: 5 */
> > 	/* forced alignments: 1 */
> > } __attribute__((__aligned__(8)));
> 
> To Pedro:
> 
> Could you provide a deeper analysis on the safety of this overlap? I will also
> take a closer look on my side.
> 

Hi,

IIUC, there should be no issue with this overlap, since struct list_head list
is only used when the stable node is part of the migrate_nodes list (i.e., when
stable_node->head == &migrate_nodes), whereas the checksum is only used when
the stable node is not part of that list.

Furthermore, in cmp_and_merge_page(), the checksum is recalculated whenever
the node is in the migrate_nodes list, avoiding any potential conflict with the
overlapping fields.

Thanks Vladimir Vdovin and Xu Xin for taking a look at this.

