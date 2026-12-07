Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 4F6F3606A31D
	for <linux-mm@archiver.kernel.org>; Mon,  7 Dec 2026 17:24:36 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gourry.net header.i=@gourry.net header.a=rsa-sha256 header.s=google header.b=P9nXIG2e
Received: by kanga.kvack.org (Postfix)
	id 741076B05B5; Mon,  7 Dec 2026 12:24:35 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 718F66B05B7; Mon,  7 Dec 2026 12:24:35 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 62E696B05B8; Mon,  7 Dec 2026 12:24:35 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0017.hostedemail.com [216.40.44.17])
	by kanga.kvack.org (Postfix) with ESMTP id 40ABB6B05B5
	for <linux-mm@kvack.org>; Mon,  7 Dec 2026 12:24:35 -0500 (EST)
Received: from smtpin21.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay01.hostedemail.com (Postfix) with ESMTP id BFD1D1C44E7
	for <linux-mm@kvack.org>; Mon,  7 Dec 2026 17:24:34 +0000 (UTC)
X-FDA: 85517861268.21.4E7FC6F
Received: from mail-qt1-f171.google.com (mail-qt1-f171.google.com [209.85.160.171])
	by imf03.hostedemail.com (Postfix) with ESMTP id D63902000E
	for <linux-mm@kvack.org>; Mon,  7 Dec 2026 17:24:32 +0000 (UTC)
Authentication-Results: imf03.hostedemail.com;
	dkim=pass header.d=gourry.net header.s=google header.b=P9nXIG2e;
	dmarc=none;
	spf=pass (imf03.hostedemail.com: domain of gourry@gourry.net designates 209.85.160.171 as permitted sender) smtp.mailfrom=gourry@gourry.net
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796664273;
	b=lhI+sXq0W7oHwkGdhjB7kUMI7fwbPOoF9G8GHCEcEx7JjDp09pDErBdMal9KlAClfh9d9d
	PHmTqXExpWekVjVVceVBOV+Kob6zR/1MrUigxeCEWqDGYyxSVji9uckWNCmxfI6ZP0/8Dr
	KD2VqVoOhOEEEA85XqrUNtlIF5sIifM=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796664273;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=8VIkNKFdSrgvptKbaTJoGeQyeKZIcplHgeJj/ckQvO0=;
	b=RnZ4HvAkaZ2cSpa3tyP5PN2yr/jOjCpBL4bi1y8RHb9i4yUClJTHeD4275HbS0HS8lwN3b
	y2TrxvGOZtCAs8Gy7vpmWvPI9qI+4jzPZQl6r0wneEUnWpF240EFHz6I/iRQnbhJBdmpA9
	Bh0YTuOB19eEIs5ll/g4F6Mdhl9Gh2k=
ARC-Authentication-Results: i=1;
	imf03.hostedemail.com;
	dkim=pass header.d=gourry.net header.s=google header.b=P9nXIG2e;
	dmarc=none;
	spf=pass (imf03.hostedemail.com: domain of gourry@gourry.net designates 209.85.160.171 as permitted sender) smtp.mailfrom=gourry@gourry.net
Received: by mail-qt1-f171.google.com with SMTP id d75a77b69052e-55c48582654so34073121cf.0
        for <linux-mm@kvack.org>; Mon, 07 Dec 2026 09:24:32 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gourry.net; s=google; t=1796664272; x=1797269072; darn=kvack.org;
        h=message-id:date:references:in-reply-to:cc:to:from:subject
         :content-transfer-encoding:content-type:mime-version:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=8VIkNKFdSrgvptKbaTJoGeQyeKZIcplHgeJj/ckQvO0=;
        b=P9nXIG2eYEikhvoNBmCczZ4GyeSpmAz6MxMFt9Zs4QAyC4TMYxgBd97pgxYZX03os0
         CfjjS689fwZ1uGn/2hSF7m+L5/DX4n1kEuCHJmFF+3MunggJ73F34+5sZkjdoDpueeD6
         2tkd7AVpdmBCe6xG3cQyhCtqawfm+vdxpCN+7LzYOVqPcz79YgGQpL8P4EZ0Q5Zi/u89
         ubfV2zlJL5htWu8Crv22Sg+srdU8lvV6hd3wVR9vNAL5L1FplTZzI9yP5VFW/hX7VGAw
         nNfg5dTxF875DlXros6pRFRB3kt9osdzXWkUqShmYzdK7vOVya9TiypdyKP7ehykFDA+
         HcLg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796664272; x=1797269072;
        h=message-id:date:references:in-reply-to:cc:to:from:subject
         :content-transfer-encoding:content-type:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=8VIkNKFdSrgvptKbaTJoGeQyeKZIcplHgeJj/ckQvO0=;
        b=DtZ3nXtq0UrtuNvLP+C6PiDaKWb7SVoM6WS1e9skZBvs9WefOwdkiCtS1TSROkdEFM
         550o7lwX+MlfImoeQM0xwdy14njSfzqj2H4TFJ0dJbPVNBZl06rDi2eZCjFZl4qzcKwS
         /jyoHXPBl6NelR2BgVlYYS+wK7SmJJKWsgOaMZTy+9b9SwekosIjsVKxwb9wMBwsWFrd
         8B8NOHMWCNJWtfhhDihDKVaDiE7nhWwpjWNMS0UzPP+iYWx5GWXMfZXs0z9EFUQb3zLx
         MJt66e/IGs3VwQjcAdZhs0xC7ZmLb9pcZR/ACdf7XNxRz+m2/9dFnDWJoTUY48OnTebQ
         XUXw==
X-Forwarded-Encrypted: i=1; AL+hErGCxgBoCzTiOcUuvPq4+k21wxtu45p3x6wvrDI0OPaw5XDrPy53gj9TrcI1ncwRDe5sV3C7rhuJaw==@kvack.org
X-Gm-Message-State: APuU4Z//X4PKkzn5gTwzmIdifqCsnYrb0qDoTc/mOaROIKKPEQmVcCWM
	/ViwXun2G8glGa3Iz8HYjTOgqPPfek9OuBw4e4dF0RQ7EgHzJEaLCxVG1t0m7Rk1Dq4=
X-Gm-Gg: AZFdTZd67rrxXumgGYS9sJOjqEmSfmLz5MigBKHa3wQ5Zty5aarvJxew3Q+lacpurkO
	JPBDVUJxaLIpaJDagzdAoBqy1ACYypNoQPk8lYdD1bd4AxEmoQ0gKvCL60G5T1+aAJjDaQVW1xY
	CgsCdWaHKonOXTgd5vjuJqcFHQGqCUT2v1vnQe3JD/T00vUP96z8df7yk1lFv63naro2VWgzkQ/
	ErTcaMIcHux9QW4EXqXWQkydYmlR4YT/2afHmOzufQdx2a/Ig2Ayii1e1tnnt8TX0FSe8PR8Jgx
	qO4OGDx3eZiLr66Xb06o8602QbaUAOdI1CGWkTcRZLCjw4qwQCoFQ9P57t5mHskrBbjGyvf4yvI
	iILNK2uTnOaC2bsw0GP2GUbja7IaKaKCN2gPxGe2zHtXN/xfsq8Gmzc1yr8MKj9c4z4r0ePy3Dn
	8n7iOX4uX12tAzSa/xSr7ksOhJ/986nhPBFdnJfuzwyUTa1VaJefI2wBi+Vv6rhTonRcjZy9xwE
	essCVLUWfI5qTzJfKvHzUxcKlc//wNnsYoVpIzo9P3aYu5GrG+ziqL55gS5Wb+/9wrnN9uSCJ7b
	ZjCNH9OMTWTgnC7kg+Q+LkzIva2eqghA3hmbghRPhe6OG1PRc8Jn0hgtrONXcu7FwBNVdYRXVkG
	Fj3yPHcHT
X-Received: by 2002:a05:622a:4017:b0:536:5696:165e with SMTP id d75a77b69052e-55e384a3896mr169053781cf.2.1796664271440;
        Mon, 07 Dec 2026 09:24:31 -0800 (PST)
Received: from [192.168.50.231] (pool-71-191-145-202.washdc.fios.verizon.net. [71.191.145.202])
        by smtp.gmail.com with ESMTPSA id d75a77b69052e-55e3662391dsm96458761cf.4.2026.12.07.09.24.30
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 07 Dec 2026 09:24:31 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit
Subject: Re: [PATCH 00/11] nodemask: switch to runtime nr_node_ids
From: "Gregory Price (Meta)" <gourry@gourry.net>
To: Yury Norov <ynorov@nvidia.com>
Cc: "Gregory Price (Meta)" <gourry@gourry.net>, 
 Andrew Morton <akpm@linux-foundation.org>, linux-kernel@vger.kernel.org, 
 linux-mm@kvack.org, Rasmus Villemoes <linux@rasmusvillemoes.dk>, 
 David Hildenbrand <david@kernel.org>, Zi Yan <ziy@nvidia.com>, 
 Joshua Hahn <joshua.hahnjy@gmail.com>, Rakie Kim <rakie.kim@sk.com>, 
 Ying Huang <ying.huang@linux.alibaba.com>, 
 Muchun Song <muchun.song@linux.dev>, Oscar Salvador <osalvador@suse.de>, 
 Johannes Weiner <hannes@cmpxchg.org>, Kairui Song <kasong@tencent.com>, 
 Thomas Bogendoerfer <tsbogend@alpha.franken.de>, 
 "Rafael J. Wysocki" <rafael@kernel.org>, Len Brown <lenb@kernel.org>, 
 Jens Axboe <axboe@kernel.dk>, Peter Zijlstra <peterz@infradead.org>, 
 Mel Gorman <mgorman@suse.de>, Steven Rostedt <rostedt@goodmis.org>, 
 Masami Hiramatsu <mhiramat@kernel.org>, 
 Mathieu Desnoyers <mathieu.desnoyers@efficios.com>, 
 linux-mips@vger.kernel.org, linux-acpi@vger.kernel.org, 
 linux-block@vger.kernel.org, linux-trace-kernel@vger.kernel.org, 
 "Liam R. Howlett" <liam@infradead.org>, 
 Axel Rasmussen <axelrasmussen@google.com>, 
 Baolin Wang <baolin.wang@linux.alibaba.com>, 
 Baoquan He <baoquan.he@linux.dev>, Barry Song <baohua@kernel.org>, 
 Linus Torvalds <torvalds@linux-foundation.org>, 
 Lorenzo Stoakes <ljs@kernel.org>, Michal Hocko <mhocko@suse.com>, 
 Mike Rapoport <rppt@kernel.org>, Qi Zheng <qi.zheng@linux.dev>, 
 Shakeel Butt <shakeel.butt@linux.dev>, 
 Suren Baghdasaryan <surenb@google.com>, Vlastimil Babka <vbabka@kernel.org>, 
 Wei Xu <weixugc@google.com>, Yuanchu Xie <yuanchu@google.com>, 
 Yury Norov <yury.norov@gmail.com>
In-Reply-To: <axbL5UqJuopSuMZ1@yury>
References: <20261127230128.111933-1-ynorov@nvidia.com>
 <20261128154039.e898002e7af1e8af883c6c8a@linux-foundation.org>
 <awuVms9ASXmn3Get@yury>
 <20261128202010.18f36e612d57eda194a6c534@linux-foundation.org>
 <awyhjqBjtnHdsNby@yury> <aw8XThqaTZg_yJWR@yury>
 <179640678376.2841792.12783333256826172134.b4-reply@b4>
 <axbL5UqJuopSuMZ1@yury>
Date: Mon, 07 Dec 2026 12:24:29 -0500
Message-Id: <179666426957.2841792.12489590114591138616.b4-reply@b4>
X-Mailer: b4 0.17-dev
X-Rspamd-Queue-Id: D63902000E
X-Stat-Signature: fgo1q763qciy5xbx4eyj4k6okp59g4o4
X-Rspam-User:
X-Spam-Status: No, score=-9.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Rspamd-Server: rspam08
X-HE-Tag: 1796664272-350968
X-HE-Meta: U2FsdGVkX1/ON972oVW/UFa0awRI/ySEZSw7PUBJT1eQQHP/UzJOnv5RE7Bq+KBJz4dr6UpTlNNSvLGmkFwBV4uOpMyZoM00RHR9Umu0O0abz+t4Vh4iWoEtjfNbbPWGX12YrgvZQVzb+UZkSqjs2klCg0z6Eyi24yyCxyyFEmN+jgQJHAoXwuQQG/cXTMVWj73KmogPh3hSacXYNqxL2o1bzOEiD5YZnSTr4RpbquhnsLxtlunBa+o6Zm/lF/Sp7FfSsNCqOB0eW+fSdWoaas8/A2ZDyjP4CstV6Ie0gureH9zvfM8gMiUzjTBSh3cwfSAQHwpGag87Vkp51X26R2Tr+jt6KCpEej7/R5lxUsy2OO/ew6Ni15XbCdFM0h8lEOoP1JTn+SeBr12ZJ8NpTzBTeWc5jtdLUEvb6bJIyZtATegCwdASqwUBGKhgrNF1m0t2CDfdJzwEZ8E7vKOUy218QiuqjRnwlbr2uFZhdgWlzW2RQU8b4Amlr4YvYOLUIWabuFBnC/HKGQiNZrZvS3oxagMP7Ooi6wGq4pNwnl+EIihBbOjntrmtTNOF7dnLvQadWsxENZIaBkH3bu5dSCguYiU89FHlp/Anpb+EHhz/xcCwkitMR2/FT/CqXrYaij04rrRm/VNBO+UKSkJNrDILuwoZOE1pGG+dKp+txPccAT0uLMk0HI/pJ1tmt4+EqEWrF3HRiHoDM48axoOVQvY24AqoanBKlhCHWmZDM4A+RE8L2pizUhlDi6PGm81AQyK+ch0EM9g/6n5w8/4u3uBDeNV3xjPrUwDXOzdywe//k+7zJfarK1XX2sgoUByJZbG34XIShVZv9Pv8/GK3SyWpRpP7H2RZZHSF5RVnB84TyUK+PHrXqqSiZIjk+yUNcQ4IoZXYfFMVyjWDNAFRDuxeMphAjthCmfDu1J/qUeMz5RQdtmKdW72N5tKPdPz0UYMWW4GMRy8w+cZ+O7G
 YzN6lEVW
 VgwIoVh/NvjAlBZmm9KbYmzMq2gwaw+tiJTqDcWQ0CCFhU9HTemT2Krasw3E+LEU9qBQVQmkbTWTJOfapqeaNtnGX3qMXXKFPPif6CxnNlDWeMJmigAsYT8ByD7kwn52XNBa67OBXdojJBWyqi/AmB6WEjH4MDLxB2IRFy9xrzGXZFa1N8fsISmbSptv8YF2Lp3g96vKJSCj75DG6uUH78uU+Ctis3+GViZ0sgrWNzlFGN05KIRFZrtU4nbNOB43FhmU0ubsoxu0doltMetRqUAl2fwtKciIasdbV6tAqvC6EnYjKvG6QlpWwiA1VoTQ0Pg2UHRgebPV9ISyosE8Y9eELmxqev/vFRPq5dJViCUIuVeCZw1pgz95SrLs3QM9riwbZDa05Zq1rKwNbodumLWpAET9ghTw3MBm5081mhKdJo2gt8DlL7v2SQTP8VfN02FXhbCerK7kvZjGJ+xsmDRBm1GXo59wyWu6cnIDt6XHuco1G+BQazGuwD8NXXJuc4ysGnzydlTyF4R2LiEhHjLvMbc7hPB35XRsW8MKTmiVJLW8huOxPkLMMPI67mDesXlMhfz4SykOiEjM=
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 2026-12-07 11:12 -0500, Yury Norov wrote:
> On Fri, Dec 04, 2026 at 12:53:03PM -0500, Gregory Price (Meta) wrote:
> 
> > if so, calling set_mempolicy() is not particularly hot-path behavior so
> > this isn't really useful data.
> 
> Lorenzo asked if this change has visible userspace effect, so I
> demonstrated that with the most obvious syscall. I'm sorry it's
> not a hot path in your workload.
> 

set_mempolicy and mbind are not hotpath in any reasonable workload.

generally people aren't changing mempolicies at incredible speed,
and if they are they're likely migrating memory around and that's
the primary overhead.

Patch 5 has a lot of runtime hotpath changes but they were using
MAX_NUMNODES as a terminator which was likely being returned by
helper functions when nr_node_ids was already reached anyway.

the answer can be "mostly there's no real observable change", and
that's fine.  However:

> Nodemask_and() measures like this:
> 
>  Configuration  Unpatched        Patched 
>  1 CPU, 1 node  0.2567 ± 0.0043  0.2580 ± 0.0046
>  MAXSMP         3.4804 ± 0.0408  1.0016 ± 0.0073
> 
> Now you see, the patched kernel uses runtime nr_node_ids, which is 1
> vs MAX_NUMNODES, which is 1024, and it makes nodemask_and() 3.5x faster.

Seems great.  I imagine there are some hotpath uses of the ops that
will benefit.

Don't see a reason not to go take this as long as the uapi pieces
are dealt with.

> In the HTML attached, you'll find more data points for different
> NR_CPUS and MAX_NUMNODES combinations. The overall conclusion is:
> switching to runtime number of nodes would accelerate most nodemask
> ops 3-4 times with this series, and switching to the sane configs
> would save another 4x.

There is no HTML attached and I don't open attachments from the list.

-- 
~Gregory


