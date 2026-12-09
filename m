Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id DAD8C606A31A
	for <linux-mm@archiver.kernel.org>; Wed,  9 Dec 2026 23:57:42 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gourry.net header.i=@gourry.net header.a=rsa-sha256 header.s=google header.b=Al65uigo
Received: by kanga.kvack.org (Postfix)
	id 06F7E6B05C1; Wed,  9 Dec 2026 18:57:42 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 0466F6B05C3; Wed,  9 Dec 2026 18:57:41 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id E77836B05C4; Wed,  9 Dec 2026 18:57:41 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0016.hostedemail.com [216.40.44.16])
	by kanga.kvack.org (Postfix) with ESMTP id BF17E6B05C1
	for <linux-mm@kvack.org>; Wed,  9 Dec 2026 18:57:41 -0500 (EST)
Received: from smtpin15.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay08.hostedemail.com (Postfix) with ESMTP id 1B5B414059C
	for <linux-mm@kvack.org>; Wed,  9 Dec 2026 23:57:41 +0000 (UTC)
X-FDA: 85526109522.15.828F817
Received: from mail-qk1-f176.google.com (mail-qk1-f176.google.com [209.85.222.176])
	by imf22.hostedemail.com (Postfix) with ESMTP id 2B82BC0009
	for <linux-mm@kvack.org>; Wed,  9 Dec 2026 23:57:39 +0000 (UTC)
Authentication-Results: imf22.hostedemail.com;
	dkim=pass header.d=gourry.net header.s=google header.b=Al65uigo;
	spf=pass (imf22.hostedemail.com: domain of gourry@gourry.net designates 209.85.222.176 as permitted sender) smtp.mailfrom=gourry@gourry.net;
	dmarc=none
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796860659;
	b=ou8oitOJeQp8NwcUM6B2yDcOuX7h0HeyS6H/2zWjUrgzKFX8uFGaCuNcynXLeXJvv3jK29
	w6Fw3PF+C8232BK7xVXhoJxlyBn8JVPjbAzDeTbA9xXmzaPKKqnZhiqjomKX+hK+phG/Vr
	qcOEduzApg83Ndbu5FDetNUV8aqgEw8=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796860659;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=6lMV6sut+FYxG1KpczVKkTLqqdkSjHmE+w6SjI0A20U=;
	b=McvilivcqSs6NK4MoAr18xv4YQ3PlCUbCKBWzIoHZfj1GETod8ilQrdJ9v403mbB7ajVDG
	mtHZQ+dfDggzE1zKDtohA955sWUbVfRiF8vvkABroEZKA9e3pnV0rvUrWBnASGgEMlp4Tp
	SJDTU80xGjoz6xtZEwaBczi37HOjMQw=
ARC-Authentication-Results: i=1;
	imf22.hostedemail.com;
	dkim=pass header.d=gourry.net header.s=google header.b=Al65uigo;
	spf=pass (imf22.hostedemail.com: domain of gourry@gourry.net designates 209.85.222.176 as permitted sender) smtp.mailfrom=gourry@gourry.net;
	dmarc=none
Received: by mail-qk1-f176.google.com with SMTP id af79cd13be357-94965745d92so165784385a.2
        for <linux-mm@kvack.org>; Wed, 09 Dec 2026 15:57:38 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gourry.net; s=google; t=1796860658; x=1797465458; darn=kvack.org;
        h=message-id:date:references:in-reply-to:cc:to:from:subject
         :content-transfer-encoding:content-type:mime-version:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=6lMV6sut+FYxG1KpczVKkTLqqdkSjHmE+w6SjI0A20U=;
        b=Al65uigod8AVDXnZgfmf0Gv+6NAnXmszUKxQ7i4d/HkBficg35jd7Mii2wy/1zbSik
         zFuS8bVLOzKeBOfgoX6Q5LreqiTwh3nwbXZC2LX7Ci+9119bmU6IUP9qY7nJeT0w9zVC
         S7coJ/ltZuosb4/80CJS5ITa7GVnbvpX8adzyZ8Hd+MNOSrA08957vcR85Ec/eYp/mU0
         71GNhkEER4vc7LQgtg5TEYcRQUuIfSpZ+bIcok+TmS4ExwM5eJGNtikzdVDCpPdIPgKW
         P8kyBmvcTj/VoP1tqE2cVJroAqvXQdJaEgYUf8JCgBrU6e92z8s8LMvbxvOCZwHojJQb
         W26Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796860658; x=1797465458;
        h=message-id:date:references:in-reply-to:cc:to:from:subject
         :content-transfer-encoding:content-type:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=6lMV6sut+FYxG1KpczVKkTLqqdkSjHmE+w6SjI0A20U=;
        b=rozC8S9xhpLfzBp88Ry+UYWxy1oxxosBcs0HrSw9q1GNaA50nYudCZJ+8FDHC6yHTy
         cfsetmIvT58qkTxGO7MSjaKmxR0+rR0D0hEfhh1+z0c8cH8phT7ZDlCk+3K7+nix0cLP
         hngO0+hvURkC6B240DtlO27Yx+tJCRtqj74Xxn/QRTNqfJQAOuV9+5sNKtBlUvHTIqDu
         5L6mIMX1hx0znyW7SeU4qjV81NOvNhq7VnItqiURxemx121pz1WiG43xiwHeHM8oijmm
         seOUhHwyVc8sGujwnPcSGXd4SkwTskedo+w2zuYbD8uK0oQhLwMu+Bsy5lcj/seNt38d
         XT7w==
X-Forwarded-Encrypted: i=1; AL+hErFmx87Ji2I7mtLH1Uc+GxSOCOP/F4q0e7heCBmFskRY12BPr0Eqjv6oyzUoAxH6W2pMzAgn3VbaOw==@kvack.org
X-Gm-Message-State: APuU4Z9gcg8WiNftK4onz+rdTDNBi1Wj21337l6cNoXseyEjG5rGmKYP
	NV0i7Of770WQNdhR/WloBOpR7ge7ADtm6w6jpw6igJDDtbnLyecbve3PVu6bXNI4FMM=
X-Gm-Gg: AZFdTZfu/Ph8kCpngzr+LheB3vQhr7qZtRubK7PNxPlo7L8MCKh42Asi0zatB7T9M+n
	FIZNY451HUrbNBkD6lgc0xCWukYmqbos+zSaUgDUptMpRbtwbtr9Jmmfk9pL1WHzPHwfIvDlfI+
	i7K0jye8odY2S68RFGD6gyRAMv7W5+Faej5eIj+OCQpciORnfRwGUM4zIUDfa7zqcYNwFNnH2J+
	Sfy6WOYW4ShbwupeKRg6xHOaAHI1OZJFwWksImJ92F2v+9J8dqJqzsxk0n+D5wz/VJ/ymz5+KpZ
	lTblKcShsbqijatD2sNXhzIt1YeCdJA3jS6zTnTm75S77LcFa7oAjCaInbAQ7QhrKBYCZz6c9hl
	8rJQP+BoM5q/zjB08Zz6mDJ5wEATSrfYYpGjVcYGc6uCbGamf0Lv40VL/DHI2EZ0K8YygwMoE2c
	BOjvhP0aGLBpa1RxiVfIXgm/ls9kmA9wh/VWdY8czLMP3XWT3oRO4WeAM8y1+c6BKM8P6H6gVdP
	nhQSK7H7lMN6ok4VRDvPBETVK8q2sVR4TUVPL0udSf7IlPitedUR8UT/oaysrtqbFaR07oKH+FW
	0GwH5Wko3h0KzI96Orq2mqZystoUf7Dav++v+SCVtoC6/m2GQoB3au74RajN3hzaop7oYIAsju1
	9fG9kPkIznmJPZ6VzHqeKO22y8BAf
X-Received: by 2002:a05:620a:4145:b0:94a:8bf:19af with SMTP id af79cd13be357-94ac2f68b8dmr732465885a.30.1796860658227;
        Wed, 09 Dec 2026 15:57:38 -0800 (PST)
Received: from [192.168.50.231] (pool-71-191-145-202.washdc.fios.verizon.net. [71.191.145.202])
        by smtp.gmail.com with ESMTPSA id af79cd13be357-94ac44773a5sm299538585a.40.2026.12.09.15.57.37
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 09 Dec 2026 15:57:37 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Subject: Re: [PATCH v2] mm/slub: Respect MPOL_BIND when taking remote
 partial slabs
From: "Gregory Price (Meta)" <gourry@gourry.net>
To: Harry Yoo <harry@kernel.org>
Cc: Andrea Righi <arighi@nvidia.com>, Vlastimil Babka <vbabka@kernel.org>, 
 Andrew Morton <akpm@linux-foundation.org>, Hao Li <hao.li@linux.dev>, 
 Christoph Lameter <cl@gentwo.org>, David Rientjes <rientjes@google.com>, 
 Roman Gushchin <roman.gushchin@linux.dev>, 
 David Hildenbrand <david@kernel.org>, Gregory Price <gourry@gourry.net>, 
 Zi Yan <ziy@nvidia.com>, Joshua Hahn <joshua.hahnjy@gmail.com>, 
 Rakie Kim <rakie.kim@sk.com>, Ying Huang <ying.huang@linux.alibaba.com>, 
 Jan Kara <jack@suse.cz>, Quan Liu <qualiu@nvidia.com>, 
 Lee Trager <ltrager@nvidia.com>, Seth Forshee <sforshee@nvidia.com>, 
 linux-mm@kvack.org, linux-kernel@vger.kernel.org
In-Reply-To: <awbyHcZjHYvOizeI@thinkstation>
References: <20261119160430.1113397-1-arighi@nvidia.com>
 <awbyHcZjHYvOizeI@thinkstation>
Date: Wed, 09 Dec 2026 18:57:36 -0500
Message-Id: <179686065695.3270528.1574394278178072385.b4-reply@b4>
X-Mailer: b4 0.17-dev
X-Rspam-User:
X-Rspamd-Queue-Id: 2B82BC0009
X-Rspamd-Server: rspam03
X-Stat-Signature: tt5jxjf7c3trf5zx6f4y8sbrskh4fqam
X-Spam-Status: No, score=-9.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-HE-Tag: 1796860659-621898
X-HE-Meta: U2FsdGVkX19PlDte7zHJlnMmOfCJ10wwAIkdX7E79BxMTAHAwMNAP0wgmhq8K8Z1C/UOewKSzB4GBwyjTgtAQ+g1eM74i/9M34zSYTJnxc843sNg4teZYp+1vdNJc8UKgrpGeeGztnNHuXUMjOrWW4YJUGe6m1aUHHWsGMDxBboH2ADTi99XRzr0dvFLMwWE5YWwoxp9cqhmEgPhquzrNWIBGevZx1eM920AQbAi4LoEaozCQBtb/T4tyO2HUc0PJeOhjauKzxnge0tiUiG/HbCUG/FxXndFMe+jhEtEzcKzlEivRfKAS+bl1lRU2g3RGHyTYiX2cc3InA5IX9k7dvyH3nc2DnWCVsI/G+IfqG4hd6JCBkdZLj5BVz/vcADPEs5WHd0d9QR+vC2/HgOz9+TPN9Bfc9A+Se24BatO0y9xgjHxQ40VQQeR2Z/b7VouSMJII6kQcnOcoESD3qNgUK7JfTcFDGh3wdt9xTPgX8KDwNwGt+8a+m7BLS25cOp6LeMo/X6XC2BAn9tx3Va5NL1UKCQn08Jppuj3n5QUR9tNv6G1Tor5kFn/D+GuW1jiCipMYKiamVHKjbGI4+xBLxzXWT7N3zpss18o/opvkMY2w+pky5KTavCVT/tm+35y0YFC6iVfuBCS/cGZ6BCVRonkTVj+dbRa1WtqAGTNEpZkzwdTCvz80tR2lNhe/w8KhoghCIDIMfQ2eUnBm//xz5a33F8IVzs5n0iBr+wqhihrwaNKEW7l3TqJx7QOs+V7ffqE22mlIMqzTTReD+w4yUgq/S6DfROORkzh9lSUz9Tx0LNTKBraYKUeGjeBOLHUWtlzMe4gi/NKFgaOtiy0uQbm0VFv/XIdUVQCZ1VgebsK/rc0nA0J1XOCpBVDWmipFUX7C4WaygoYZ5w1OCynDQbfoPYgoHl04Sj0IZJQiDLTmpsJhvgLzKeq6vwq/OKbZZsijKls/d3c0R1zhTB
 Bo93PJja
 8djeg82t3G+SbLozhntKrtcTt2dLZ3PmWwo06JoHr1WH25Wlex57rMW/4VeQOmbHxAymth9arNZ3x3SYytKH5c7/yFb3twgmqxTX6Z4bCHq0OExEZUwhOPUHDh1soLSKElLVQu1Af7r1qvc6niPpZ7cCYzLJi2U0BL5FwFsmeWyAIHKpzAAAAb/iGlv0rEC0wU7oVhzxMWxaMkGgTipLx+NugIsHJMXu243NxEKsrqNmILWzKJCJGUlXNDGu7hUhHwi+QtZw/2H7hbA1QflxIvnhpcebG9BJeGB6scEuxZjzXWDPTWfRzaCdw/3kDcez+n9bqYPQi1dpeUz5/HBRJkxgsQ+82aeBTsQCJbyU8IdDavFQic66sSr4Lw6ZH6G3NViiemXkixI8hOZRvIAng+dCG70TQTIM8yybBO/wmk+0sLuab/SispKm9gmG8xKp9rGi1+tE3dPRDpA8Y3wZIZgzPljzuhSyeFUE25cW+NjFkpjZAkkhKA0hENfmcqVKjAOee8X6xb00Crou8mnO3uzfJKm4A2/WYFffplkB6jtI4YpGDUJ0S8zE1jg==
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 2026-11-25 15:08 +0000, Harry Yoo wrote:
> On Thu, Nov 19, 2026 at 05:04:30PM +0100, Andrea Righi wrote:
> > When the local node has no partial slabs, get_from_any_partial() and
> > __refill_objects_any() take partial slabs from other nodes.
> 
> There's a tradeoff between memory usage and NUMA locality and the
> kernel by default favours reducing memory usage.
> 
> This could be tuned by /sys/kernel/slab/<name>/remote_node_defrag_ratio.
> 
> > The scan
> > only checks cpuset_zone_allowed(), not the task's mempolicy, so a task
> > bound to a node with MPOL_BIND can get objects from nodes outside its
> > policy, even though new slabs for it are allocated on the allowed nodes.
> >
> > slab_strict_numa doesn't help here: when the local node is in the bind
> > mask, apply_strict_numa_policy() leaves the node as NUMA_NO_NODE and the
> > allocation takes the same path.
> 
> This sounds like an issue to be fixed in slab_strict_numa?
> NUMA_NO_NODE allocations should still honour the mempolicy, no?
> 

had a similar thought, also curious why userland should control slab
placement with task_mempolicy() this way.

wondering whether it just makes sense for this to always be local?

-- 
~Gregory


