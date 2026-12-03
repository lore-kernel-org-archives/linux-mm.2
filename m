Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id ADFF6606A330
	for <linux-mm@archiver.kernel.org>; Thu,  3 Dec 2026 20:05:39 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=kRGsAAnj
Received: by kanga.kvack.org (Postfix)
	id D48B66B05BC; Thu,  3 Dec 2026 15:05:38 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id CFEE16B05BD; Thu,  3 Dec 2026 15:05:38 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id BE8E56B05BE; Thu,  3 Dec 2026 15:05:38 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0015.hostedemail.com [216.40.44.15])
	by kanga.kvack.org (Postfix) with ESMTP id 9685C6B05BC
	for <linux-mm@kvack.org>; Thu,  3 Dec 2026 15:05:38 -0500 (EST)
Received: from smtpin24.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay02.hostedemail.com (Postfix) with ESMTP id 75ABA12013D
	for <linux-mm@kvack.org>; Thu,  3 Dec 2026 20:05:35 +0000 (UTC)
X-FDA: 85503751830.24.C8DD8E1
Received: from mail-yw1-f169.google.com (mail-yw1-f169.google.com [209.85.128.169])
	by imf24.hostedemail.com (Postfix) with ESMTP id 9DCD418000E
	for <linux-mm@kvack.org>; Thu,  3 Dec 2026 20:05:33 +0000 (UTC)
Authentication-Results: imf24.hostedemail.com;
	dkim=pass header.d=gmail.com header.s=20260707 header.b=kRGsAAnj;
	dmarc=pass (policy=none) header.from=gmail.com;
	spf=pass (imf24.hostedemail.com: domain of joshua.hahnjy@gmail.com designates 209.85.128.169 as permitted sender) smtp.mailfrom=joshua.hahnjy@gmail.com
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796328333;
	b=q1vJFX6+Wjil9HvBCBpzTXYCMl6iHXHyARiDeSH0H7k1aWpGq8qxTx+ew3GnbLMjGeVezR
	BQ7IDp55Mu/4sVq8LF1khu1ltIMWeVI9Fw43tXKDH2LZe16sCc03q4/39Ead8wg+9Mnmxv
	S2+bUEIkuIlQGYqqrofR0R+REtnqrCc=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796328333;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=O1otwlP2sk6odBabRoIqGMger1g7qZltQM7Az/CbuWo=;
	b=XRkBKhqWCZOrNx50jh/5NPHIlI8y6aqo4hpGYDBGACLFv5jz/MWg3KHkho23M8Hubm0tVs
	ZagZW7D2qkI3sf4lOlkzfK8rUjdPqiKglThzsi5ulGUnq2Q8QWEh6a7/fdHz+dEG3dBNq4
	hdKpZ/5Ikx6EBf6zos9sNT67F/WfGiI=
ARC-Authentication-Results: i=1;
	imf24.hostedemail.com;
	dkim=pass header.d=gmail.com header.s=20260707 header.b=kRGsAAnj;
	dmarc=pass (policy=none) header.from=gmail.com;
	spf=pass (imf24.hostedemail.com: domain of joshua.hahnjy@gmail.com designates 209.85.128.169 as permitted sender) smtp.mailfrom=joshua.hahnjy@gmail.com
Received: by mail-yw1-f169.google.com with SMTP id 00721157ae682-8b595601695so1849257b3.3
        for <linux-mm@kvack.org>; Thu, 03 Dec 2026 12:05:33 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796328333; x=1796933133; darn=kvack.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=O1otwlP2sk6odBabRoIqGMger1g7qZltQM7Az/CbuWo=;
        b=kRGsAAnjhNQo3gO0mv8G9rrqYCpeFkroJL0rpMqCQavOuPPWDoD8QkbqsjIR5IXkYH
         /Meajj1VUmfQJ6gEv3he1YotV6ca6BHC9LNDk+KqWe43IkHUUEFxPF/YmIIY6t5nKXoJ
         5ndh3C/kqgZlUvS/zxOzmDkxcdeJ6uZEyKa9+WFA3joWH2pcHGv9uUIP7QtA6jyoeY8y
         p/iMvIwi+xbwXB+37cOm6W8bSu3Ffpdz428QhromLV9dw8Sqs0GjwTHTU08LOvlh1pU8
         k1xgHqTqD2DoYpgD/ySIv0/4FJpwoqdIt4CwQNERTvgHeeSM/cGHqqMkFKsYhx4HMX5n
         Dr9w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796328333; x=1796933133;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=O1otwlP2sk6odBabRoIqGMger1g7qZltQM7Az/CbuWo=;
        b=oVSBNHB10Nh/C8dWIJDxJgTogFzYggB/xRFbJvUNSeqJJ2Spueq68lYGt3Apqr9HSV
         dALdmmDO0Ldy6k5LTW0vyvKOB5yIVOjTuQMlFAFe/edi4QRQ8fPve5DlM+lgnp/0QC1P
         iDbQE8a2zn89DURjcPMzupAreQdWgRLAyb9gOqcno+/ClikzyJBUx7D8yKOCU32a2xj3
         Uj1mqVecC2OGabGYTADNiMC2VZGp8LMx+QkxjIuvL/5/bLzUhbsA0EHAdZ+Sz/j7zyyJ
         PBMH5bpJnKM6fTJvFfIBIPJBxXryvYbzouP12aAgczpm9D1h5eze5yLi6dGMgP9BEhUC
         2RhA==
X-Forwarded-Encrypted: i=1; AL+hErFRyZcKjRpUvrAhM3q5vCBEfuQvF+X5e/M+X9L4Z+Xf11UWKLgMe/7Q7RQnWrF5b5MiNlhkfjdFIA==@kvack.org
X-Gm-Message-State: APuU4Z8qiKlRvlGKHn/WiLxydGECDQRejzvCTqO2EN/rKAQl6VWulXBv
	YSDzrv/9EbiU6dVpQsS/ZXx3silZX+KUChPXnWMSWKg8WXHG1IqQi84w
X-Gm-Gg: AZFdTZdq1x8BZG48+oVaNY7jOBf3GtimykKdbhvBlTH3fz/x4muzoRK+6IVGUl8WKrY
	ZHlvPtvsDe26ANzTZgdJf70STObTewMYMq2rtKB+MRzT+ApX0QggqZS0gLQNUTD61akky01gMUM
	NVkOhdtNJIef+Ud+rbtQxUeyYQgDfooRaWBQNW0P3rjzbbhcePE9Rp/0+4EAqTVpyFX3b9jPjTx
	OdUnDspC71AmBIXRj/TSH4DN1jCD66iaIYy6KHRJEmURH2OGyql5HlLhSDEQvHFHyYsMF+jjp35
	U00ykUW0+PMJU+R2eBv1PxAik/fqMFt7ZNsD1X1XfHz3OaqWCWW3asdPZuhVkHnw94OclmvQSlr
	Z10NO5tZCQvXuRfDrfzL5qsKpwAE0Ik0JfhkH/VartIQKPQcA+MKUAe2gtERTSFjiz6qbelJMGA
	r/yey3CUesHbag5G3KaBOwsNz/fAHLZyodex6s7ph1JDc/HxbmqU62/qo7jcKBZ/UmHnUbwyuSC
	LFdqFgYrupqPhKGUAwX9Me98qrIR9WndqzmBOlglDc9JksbZTRK5AT2EaIXHDxI4oC3MTdk2WG/
	Fukwnojon2Mpinfr+vqv/j20Ax8WDW5kCoXkAHAM/FMawERiTbvLFq2YCAE=
X-Received: by 2002:a05:690c:442:b0:8b1:567c:e7b2 with SMTP id 00721157ae682-8b5204a1eb1mr178013017b3.39.1796328332530;
        Thu, 03 Dec 2026 12:05:32 -0800 (PST)
Received: from localhost ([2a03:2880:10ff:a::])
        by smtp.gmail.com with ESMTPSA id 00721157ae682-8b5202bf474sm176147447b3.21.2026.12.03.12.05.31
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 03 Dec 2026 12:05:32 -0800 (PST)
Date: Thu, 3 Dec 2026 12:05:31 -0800
From: Joshua Hahn <joshua.hahnjy@gmail.com>
To: "Huang, Ying" <ying.huang@linux.alibaba.com>
Cc: Johannes Weiner <hannes@cmpxchg.org>, 
	Dave Hansen <dave.hansen@linux.intel.com>, Andrew Morton <akpm@linux-foundation.org>, 
	Michal Hocko <mhocko@kernel.org>, Shakeel Butt <shakeel.butt@linux.dev>, 
	Qi Zheng <qi.zheng@linux.dev>, David Hildenbrand <david@kernel.org>, 
	Gregory Price <gourry@gourry.net>, Zi Yan <ziy@nvidia.com>, Rakie Kim <rakie.kim@sk.com>, 
	Kairui Song <kasong@tencent.com>, Barry Song <baohua@kernel.org>, 
	Axel Rasmussen <axelrasmussen@google.com>, Yuanchu Xie <yuanchu@google.com>, Wei Xu <weixugc@google.com>, 
	Baoquan He <baoquan.he@linux.dev>, Baolin Wang <baolin.wang@linux.alibaba.com>, linux-mm@kvack.org, 
	linux-kernel@vger.kernel.org, kernel-team@meta.com
Subject: Re: [RFC PATCH 2/2] mm/vmscan: don't demote in memcg limit reclaim
 while the node has room
Message-ID: <20261203200426.3155944-2-joshua.hahnjy@gmail.com>
References: <20261130215258.2202513-1-joshua.hahnjy@gmail.com>
 <20261130215258.2202513-3-joshua.hahnjy@gmail.com>
 <87qzg1yv12.fsf@DESKTOP-5N7EMDA>
 <20261201155714.294531-1-joshua.hahnjy@gmail.com>
 <87fqwgzau0.fsf@DESKTOP-5N7EMDA>
 <20261202150538.294531-6-joshua.hahnjy@gmail.com>
 <871p7zxaxb.fsf@DESKTOP-5N7EMDA>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <871p7zxaxb.fsf@DESKTOP-5N7EMDA>
X-Rspamd-Queue-Id: 9DCD418000E
X-Spam-Status: No, score=-2.8 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS autolearn=no autolearn_force=no version=4.0.1
X-Stat-Signature: wopuzdkns8rxdyrynaor4op3p8dmnbc1
X-Rspamd-Server: rspam07
X-Rspam-User:
X-HE-Tag: 1796328333-637858
X-HE-Meta: U2FsdGVkX1/8z4ufeoIMwS7BOBI0Ku2HH4a6LXAYi51ahaf/jt6budbLl37c0pS4UTJbuRzJ9Xg2XuSzxGZyoOiThSC/MPR7DeSWZzhasqyi2zWBtvR104eMP6kOF07XK4bv2ervJCixqb+EIGKLTghBHlMLxcITjd41+Klt0ETVJ4xw4xWtyDpJwVCmSQw0vHGJMuq5OI/rFXISFVU8mFtxXlZccT+FTTpltO7kvx3FL0c+XeaDnjbGRkQFLBf2OPyJigJfjA8D0fIZRXlSUdzfLY61sbPe19S0TcHXxhHIm9BgFsQBfQ1p1HYfv+w8hYh9pO67PjoSMS8FNUgne85IBa/N4kdNQ7DfiHy1CF9xLsNZo9t1LDviw7UqmQNMv53UnTB4VcN4edj9QldLsPgHeN7Zmq3SCD2QVbBDP0afb1bcrZ4A4yQ/TF8Rj5aMCL1rX7XBm7yZ1BDKDaxSHRSW+b4dSpkPQEKUjwBZCQPOZYAxmWMAvqxl39YWh3C493bsSxBrXsiafcrTVEh/6DIh6TyBNWVS3bsqjkhpTD8y8ddSy/y2At18w59xW5oDEyIqBUM8UwfUljeTbZz/ZKZ8PcLznBtUBL8G7iq/Zq+oA91DIqLgaIPNfV+bkpOUwuZ+rxxT9daDofDfgzWalCU+HxieJ+fMrQpxIqf9y5peAZgZJhXYaFRH+X2TjpYyYYQewYwXYj+L2QFdZroMscBrX4vg4X+YSG7bzFlARjiyefwR+UUo8WQjrCBhIkxv5sL1rSFSVketT/4XKfiA6Z0/e8dbTKi5G0ghLiH2jrT2o/y81rmbiIoBKMdLF5XdCeg2OO/S9bvxuO81dLvY9YGULDx73AV6cKpF2yWk/KxETLxDfAAviRWi4Rf3yCJTi6oFj1YjbGWOiFDryX0iucppJ33zccyEq5IlR3+t/gOPhMYmYrKWm1C+7cGRkmKcfUKQi6+C3dl8Av4ioX8
 ic/5U8pE
 KjgjesDyIBkS3YKa+ZH7YHjO9hjngpo1VzBrTwCpj9kapQNCkYytxjtxXqzG1r3QIclo2GP2J8e466SKTxqhpSUz9op896TOOxMNy2DkSD6jyrNT/wrYLomgFUb/J41gkap3XK4Xq6XZtYW1Ig0VUk+PSyG3cEpAg5hQsnRE8HtyoYTWJqVD2Xo5yCOoXWVORwwM7cYrsKXaqll5LB0HCpc8Izy9FWGtqOcrB+2li9+AOOzIr52wpNqO/aqU5NEs9WslJoRaJlB135HGMp0OwNTQG9w2Fo1ImVAal7rlIRXhKzUXP+Q6RsSHVsqMbukSGf7rvhwb5xIaw8cYTn5sNEnJC7Os5rNRKvBulDvPU/6i4xevtmxq9LRjvOENVKBOxE6Ra7zR5EYgB197RI8VkjvlmFBPzAzMWxag3RgEGAZ4CkbR+jPBOemZXKuJZydPFZoVOAVh/+Kaoehn8rHo29Cz5gpZasvBf5MtLH6xQwOqrQxQ2SscOrCS63otq0yLPU/vlNmg9tUfKx6rl2bwGF6OLeMAcKbMO1gzmsp7LT6z+dNHi7Gl1L+MT6dlviwwS1uzVy55IswXx6GICZR5O73c27DC0VXb7pVD3nPV4anKmRokbi3GJfIYRBGjFjdlyESKA6t+Qhb2G4PdpZHxlhCsPnbGfN74Ky+wO+0ngevlipupKN10le1BOXd8tvTgp+qbSb5vbI5qJj4bBLMhJaPCoe4zyUhYwa5wEfvQHL9uJoceHX/XuFUUAs6izo0ioAlSMoPtC4iJftMU=
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Thu, Dec 03, 2026 at 12:09:20PM +0800, Huang, Ying wrote:
> Joshua Hahn <joshua.hahnjy@gmail.com> writes:
> 
> > On Wed, Dec 02, 2026 at 10:16:07AM +0800, Huang, Ying wrote:
> >> Joshua Hahn <joshua.hahnjy@gmail.com> writes:
> >> 
> >> > On Tue, Dec 01, 2026 at 09:45:13PM +0800, Huang, Ying wrote:
> >> >> Hi, Joshua,
> >> >> 
> >> >> Joshua Hahn <joshua.hahnjy@gmail.com> writes:
> >> >> 
> >> >> > When a memcg hits a memory limit, reclaim demotes folios from toptier
> >> >> > nodes and only swaps out the ones it fails to demote. Demoted folios
> >> >> > stay charged, so it does not bring the memcg closer to the limit.
> >> >> > It still counts towards reclaim progress though:
> >> >> > - try_to_free_mem_cgroup_pages(): If demotion can satisfy the nr_pages,
> >> >> >   pages are not swapped out.
> >> >> > - try_charge_memcg(): Demoted pages count towards progress, so retries
> >> >> >   are not used up.
> >> >> >
> >> >> > When toptier nodes have room, this is the undercommit case that commit
> >> >> > 3f1509c57b1b ("Revert "mm/vmscan: never demote for memcg reclaim"")
> >> >> > describes at the end. A memcg at its limit keeps demoting its own memory
> >> >> > to the lower tier with no bound, as long as demotion target nodes have
> >> >> > capacity to take the demotions. This leads to memcg-limit bound
> >> >> > workloads on otherwise empty machines to run mostly out of the lower
> >> >> > tier. If NUMA balancing tiering mode is on, the demotions constantly
> >> >> > churn against promotion that then brings those pages back to DRAM.
> >> >> >
> >> >> > This has been observed in Meta production workloads, where we see
> >> >> > pgdemote_direct taking up about 80% of pgsteal_direct, and CXL bandwidth
> >> >> > continuously being hammered while DRAM still has 60% of its memory free.
> >> >> >
> >> >> > In can_demote(), for non-proactive cgroup reclaim, don't demote from a
> >> >> > node that pgdat_free_space_enough() considers to have enough room, as
> >> >> > long as memcg can swap. This is the same check that promotion makes
> >> >> > to determine when the toptier is full.
> >> >
> >> > [... snip ...]
> >> >
> >> >> > +	if (sc && cgroup_reclaim(sc) && !sc->proactive && memcg &&
> >> >> > +	    mem_cgroup_get_nr_swap_pages(memcg) > 0 &&
> >> >> > +	    pgdat_free_space_enough(pgdat))
> >> >
> >> > Hi Ying, I hope you have been doing well, thanks a lot for taking a
> >> > look at the patch!
> >> >
> >> >> pgdat_free_space_enough() is much larger than WMARK_PROMO.  Is it better
> >> >> to use a watermark that is closer to it?
> >> >
> >> > Yeah, that's a good point. Thinking about it again, I guess space_enough
> >> > is only the ratelimiting threshold, so it wouldn't make much heuristic
> >> > sense here anyways. Maybe pgdat_balanced() is a better fit here? Then
> >> > this check here will be in agreement with kswapd.
> >> 
> >> I'm not sure whether it's good to use pgdat_balanced() directly.  Could
> >> we use a simplified version with just some extra free space to deal with
> >> stats drift?
> >
> > I think you could have an iterator that just checks the usage against
> > the promo watermark, maybe like:
> >
> > for (zone) {
> > 	if (!managed_zone(zone))
> > 		continue;
> > 	if (zone_watemark_ok(zone, 0, promo_wmark_pages(zone),
> > 	                     ZONE_MOVABLE, 0))
> > 		return true;
> > }
> >
> > As for if we need the extra free space I'm not really sure. It would be
> > there to prevent an accidental demotion skip, but given that the drift
> > can be at most 125 pages per cpu, I'm not sure if it's big enough to
> > cause too much concern? Also I think this would push the error in the
> > other direction where we demote when we have enough room.
> >
> > I don't feel particularly strongly about this, just wanted to think out
> > loud. FWIW I think migrate_balanced_pgdat() does something similar.
> > If you think this will be a concern, I'd be happy to just change that
> > watermark check above to promo + step.
> 
> [snip]
> 
> IIUC, if memory usage < DRAM size, we want reclaiming; if memory usage >
> DRAM + CXL size, we want demotion to create DRAM -> CXL -> swap memory
> hotness tiers.  And we demote in between as well.
> 
> If so, I think it's better to use WMARK_PROMO + drift margin, to avoid
> missing the second situation.

Ah yeah, that makes sesne. In that case I'll go ahead and send a new
version out that uses a step size as the drift margin? So it would check
for promo + (promo - high) for the zones.

Thanks for explaining this to me, Ying. Have a great day!!
Joshua

