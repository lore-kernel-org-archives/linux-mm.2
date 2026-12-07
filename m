Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id AF596606A31D
	for <linux-mm@archiver.kernel.org>; Mon,  7 Dec 2026 18:55:46 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gourry.net header.i=@gourry.net header.a=rsa-sha256 header.s=google header.b=PjoekuX/
Received: by kanga.kvack.org (Postfix)
	id BB8096B05B2; Mon,  7 Dec 2026 13:55:45 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id B8F1B6B05B3; Mon,  7 Dec 2026 13:55:45 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id AA6176B05B4; Mon,  7 Dec 2026 13:55:45 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0012.hostedemail.com [216.40.44.12])
	by kanga.kvack.org (Postfix) with ESMTP id 7F6906B05B2
	for <linux-mm@kvack.org>; Mon,  7 Dec 2026 13:55:45 -0500 (EST)
Received: from smtpin12.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay03.hostedemail.com (Postfix) with ESMTP id 081E8A0A5A
	for <linux-mm@kvack.org>; Mon,  7 Dec 2026 18:55:45 +0000 (UTC)
X-FDA: 85518091050.12.A5281A0
Received: from mail-qv1-f43.google.com (mail-qv1-f43.google.com [209.85.219.43])
	by imf17.hostedemail.com (Postfix) with ESMTP id 2273240010
	for <linux-mm@kvack.org>; Mon,  7 Dec 2026 18:55:42 +0000 (UTC)
Authentication-Results: imf17.hostedemail.com;
	dkim=pass header.d=gourry.net header.s=google header.b="PjoekuX/";
	spf=pass (imf17.hostedemail.com: domain of gourry@gourry.net designates 209.85.219.43 as permitted sender) smtp.mailfrom=gourry@gourry.net;
	dmarc=none
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796669743;
	b=6rj83wpm6vLo47EU05svk5/a7Yq1+WBIQN4o2sPbRZPi7R6d+dUB0z83HZaeC+Cb7bi1s4
	QAZySaN9HrBPrcL95pgKPKByqWNxE8XFrxmcGdDd3IYJdFjQQydrfcusS84pqnmx20e8/Z
	agU03698ZH5N2oX0eTnpQZqfR4xG08Q=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796669743;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=v1ks2ZL1xkHMCshW5rJsIF721c7rEZjXQRGmm/s87AE=;
	b=3dBPzS4zp6ZXnineI67O9LYEOFH2knuBlA/3/5Xp2NID/h81PuQ0Yc3K5h2fpFai+K4d1D
	xx7a8WcFYOkQFHFgg8Gn+i6LRZ86/OYEGvPiWqjXfu2tHEKgGc1QKmqpSJIUTm2yRp7yHN
	G6OyVSJBFsBGAGRXF5HuA/NiAzm/nzI=
ARC-Authentication-Results: i=1;
	imf17.hostedemail.com;
	dkim=pass header.d=gourry.net header.s=google header.b="PjoekuX/";
	spf=pass (imf17.hostedemail.com: domain of gourry@gourry.net designates 209.85.219.43 as permitted sender) smtp.mailfrom=gourry@gourry.net;
	dmarc=none
Received: by mail-qv1-f43.google.com with SMTP id 6a1803df08f44-921e49d62d4so22977936d6.0
        for <linux-mm@kvack.org>; Mon, 07 Dec 2026 10:55:42 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gourry.net; s=google; t=1796669742; x=1797274542; darn=kvack.org;
        h=message-id:date:references:in-reply-to:cc:to:from:subject
         :content-transfer-encoding:content-type:mime-version:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=v1ks2ZL1xkHMCshW5rJsIF721c7rEZjXQRGmm/s87AE=;
        b=PjoekuX/j5nEL5Bpf2/c8D9LPkKwz1GUNNUTjSLkoz/uWdc28Ut4CjyTj/fauqDXr6
         maFvLZjioOlWuOL0srSti5VPr6ZF6SwnT378GLP0UKl2Z/uEaSeqsvnnjn/mCUmSxvYo
         E7SQXw5xfTnumTkjQHXOwkl15iHug4zRjUc1u5f3ReA8QYLJue9vOb8qVA/TODg3r1C5
         myaF2k3UgI53yOPGn9tkCf8YxBg+jXAHy9o77v24bm2df3+23TClu9V3zl2GSm/3RezY
         qSx+uyAAnSdlF/IZU0A3Z3XF1R0soVmpHpjbSnSHmTKhXNGNdUCdPSJQFbDNuZZGIgNT
         BERA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796669742; x=1797274542;
        h=message-id:date:references:in-reply-to:cc:to:from:subject
         :content-transfer-encoding:content-type:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=v1ks2ZL1xkHMCshW5rJsIF721c7rEZjXQRGmm/s87AE=;
        b=1VH2zBqaPFjpZoEt9Du4FAPFZ8Re9DtR5cMDKK2bB0baV/CHB30Rt10R4mbkd2pUqw
         wkj/h7dYSo6stUM7HznKvijAHNVZsFjSefM8w4WSiVtBBrVpnKrOVKPJkr9cFbfDZFVF
         VGdR4Ruvvl2+N/vaP0dLN/DDZfvqep7fBkZEbJwAnWzY89/EYEky8gthe7zsVUQfEufh
         JJjp8LJq4TLTO1wwtQ0TTknur7uVaMkHMqnsfSyQWNHZ3u53RgLSzzFnPWoqCdoNbb8+
         ZN73m/b4xhQkPaf3zYNNz1BdpfrhBMWAiCqPfqfaQDuGLqfQD3Jr4sCERm27Ptb7Uc6a
         XlzQ==
X-Forwarded-Encrypted: i=1; AL+hErGWrezgzm9m2EFz8AETeiwz3fuU6u6lTucAN0Tm25N8xiPjfTePBMSVpXyZW583YD2ne/jhxNw37Q==@kvack.org
X-Gm-Message-State: APuU4Z8WXmgxmpj1kWYV2UU/oXj/XIpGrK57H30VC0NaK1HeR503y6fW
	X4L/dGf5moaaOADnwg7SEWqwj9lbeFo4kIJ9EoDNOVUIXeLIR5a0BEb5/zCTLxHSXF4=
X-Gm-Gg: AZFdTZelyT95hgpmn1J1s0hAOT79FNTY3P6E1P5YPl5/aUXZslLPRSVC0wS0G8pdGjR
	mQhnfVOKeH1Fno3UIHfxSWZzrZUCYPV9V/u38pP0R2JhQQ0L/8VvOywsdMKVv2PxVZYQcPhnKO5
	UoQR8HpltSYoFGlQbr7ASuGIN/n1NWbTF4BBDYYA0ceuCnn4cDcjE2/AUdr0UPyPiScvkECUjvL
	NJ+89OPaADyL5dUwQpwyRLgEr6yJcnWMvnQkhRzcnefOA9cUVaDus05rXB8Q7MxZ6QP+BKkgm6O
	F4cFZbs1D3IWNzkpe+UpSDo6CJz0nssgFCtZDu5x7Uti5hZFuOhWqxjTTM/CfRzdW63+FUqll4J
	1hJt+50slh2YNYWOQUlJj2KfXswVHWOo5bSCMfscS0+QNFj+4kdBO1fZIA32RmjobqW0qqCQTyx
	SJb9U8+r2MibFEbIPZ5lAaSiymm1VER41WplwfSRQUezMNE+K2lvCue3w2xpb0+5mYRst6NCN4P
	zvY3Wi7h+EQLhoqyuXB2EQHGkXJWWUe4CO1/RsOHXSDn/7P9Qcp212F5+uoLKV51Jks3JtO1ikZ
	/0SWUWrYhGQa3beP+55GaFU9y2Q86MckdZAY9mkesl0sXX4r9vnY9a5W4yg2AQd6aLApNr4R1q9
	ERylu6ug=
X-Received: by 2002:a05:6214:20aa:b0:917:8a83:a15c with SMTP id 6a1803df08f44-921e247b1b2mr175778656d6.34.1796669742162;
        Mon, 07 Dec 2026 10:55:42 -0800 (PST)
Received: from [192.168.50.231] (pool-71-191-145-202.washdc.fios.verizon.net. [71.191.145.202])
        by smtp.gmail.com with ESMTPSA id 6a1803df08f44-921e057db21sm97380626d6.18.2026.12.07.10.55.41
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 07 Dec 2026 10:55:41 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Subject: Re: [PATCH 0/8] sched/numa: Placement signal for memory that NUMA
 balancing cannot migrate
From: "Gregory Price (Meta)" <gourry@gourry.net>
To: Zi Yan <ziy@nvidia.com>
Cc: "Gregory Price (Meta)" <gourry@gourry.net>, 
 Qiliang Yuan <qiliang.yuan@linux.dev>, 
 Peter Zijlstra <peterz@infradead.org>, Ingo Molnar <mingo@redhat.com>, 
 Juri Lelli <juri.lelli@redhat.com>, 
 Vincent Guittot <vincent.guittot@linaro.org>, Mel Gorman <mgorman@suse.de>, 
 K Prateek Nayak <kprateek.nayak@amd.com>, 
 David Hildenbrand <david@kernel.org>, 
 Andrew Morton <akpm@linux-foundation.org>, 
 Dietmar Eggemann <dietmar.eggemann@arm.com>, 
 Steven Rostedt <rostedt@goodmis.org>, Ben Segall <bsegall@google.com>, 
 Valentin Schneider <vschneid@redhat.com>, 
 Ying Huang <ying.huang@linux.alibaba.com>, 
 Kefeng Wang <wangkefeng.wang@huawei.com>, linux-mm@kvack.org, 
 linux-kernel@vger.kernel.org
In-Reply-To: <CE04EB11-F03F-4C45-A5BC-F6950AD2B9C0@nvidia.com>
References: <20261206-feat-numab-series-v1-0-2af21ad24718@linux.dev>
 <314B1CAB-97D6-4783-87A4-2069EC03A0D3@nvidia.com>
 <179666043235.2841792.13416252302668729373.b4-reply@b4>
 <CE04EB11-F03F-4C45-A5BC-F6950AD2B9C0@nvidia.com>
Date: Mon, 07 Dec 2026 13:55:40 -0500
Message-Id: <179666974051.2841792.680661504294918838.b4-reply@b4>
X-Mailer: b4 0.17-dev
X-Rspam-User:
X-Rspamd-Server: rspam06
X-Rspamd-Queue-Id: 2273240010
X-Stat-Signature: snduq4ct78ox7efbbxixohp644685cka
X-Spam-Status: No, score=-9.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-HE-Tag: 1796669742-205090
X-HE-Meta: U2FsdGVkX19UTKX2QwIkIKg+eCayfByPname3QgrISRvyj7pAABfYuyr+Q2kX6LPkZvj7E4otNMCUNSdeaJnwuIiLNtJ9uoQ/fVfn/vojLEVLrIHcWUWpQ7VkNhcsgppjr0mRSP7h5+/PkJqujLxuZMCx6rgitw3MLYtaRpiUolly3G4CVh65ui/splEoe7RxAVL69vJ99ptlcC/ZObC3V/7lWi9UhYYqWx8Hf5wYNHXpWBnBKMAAvbBZFqPsODNtB2mJhB+rVsqqRugVvKs8SXwSX3AxpIyeUo4oBa0WxTuXMd2UlHZaZb4aXp9LAPycynwIAZ5jZwmF+cRdSsfNSkslwnbxbVqM0eW0ymPoj7RLC/RWWRM2nKqhQHDjU1dCtU+LkzClN+VWqtmHExkFtyeg2Z9CLuhYtdhvi2OhEtNkOo2Oaz6N1cMa6MzDWxmLsuYVN8fSmgUUdTy+eH/CDo+sCeWzwmxnz3RKyMuWkAirwtvbsZjtfMspKGXbfh+yScwEQEFE65Y7tqbz1I6mluHTm7X9NgwqcD26KZ/tv7J4/BJF7H4X07dBQzl+jpNN09J+SOvf/qufVZ9uuPaiOBMNKbjQbGOos0Kw3YX16E96A1GzSho+if2Tmt2/x7Ytw/r0o6My0IZqV3lrwFdE6fKisB/ps4Yt6PCxiXAwKh4k4aAvUF2XEJb+c+YQw9ssHDft20U+cut8fLjukTE/DIb/rmiAN6GFzlT8I3x9h6chg7hMljC0habMwFyG1g/8kiuRM90YgJNjMOcygjw+zMvgcXLQTJBhG05D2IJ9kVLOLGl/N3c5Al5TdYU1k5IWSWGB7x05jsdWcrNG3x0BXX3Vza4KJoSmnOE7aNE77zr0UszoLbiIebPnPFZMxOKM4/p7pBOpNLwg51U4lEpIXmTiqq8mPwrtYVnAeJQkSOXqZoNc2qKpW8NpHOw5hEjBDb5CeFWz1sXyJq3atg
 SFGJjNaD
 J0MPSbF4W7stzSIQ7ULzMi4uSrT5ISIthYE7iAMc30sHqxqRzyeKHYnSPriSYZOLcqRZzfCURq9l1QnjQWaVDE/bTtZ/U7c/+fM06+8KSg365N4AIu0gkjzIzfNvxvmrUZIwyzCQstMxrOZHomzuj8YNB/klk/1Hhv3eciIEtNy80KeI1qVBrVyy0y+3fZVVZSKVt4OND8FF9wBoYCSbf0fqdY0lw8u+KR3xeaYl4aeZYQJbOa91fZltvOEs2KQqbCnQAanBvW1xtPSjlM1kzjrbTp4kWqhk+qIkQ4w4QNgqQ9tgZJbi2ccjbIKfSoVxobOlDRhBYHD/3xiDqbeYklbV9MlLyRS7i6YGI6GflFpFcuqusHbnB5ThWZoNXRTXMqi6Iwu40irPbhQcb/MTE3YCsRTCDI0geolvDxgWBlfhCr8jY/QomE6n9iA==
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 2026-12-07 12:34 -0500, Zi Yan wrote:
> On 7 Dec 2026, at 11:20, Gregory Price (Meta) wrote:
> 
> >
> > this seems... reasonable.  Though a lot of the sashiko feedback is
> > essentially "this is a highly inefficient way of doing this", which
> > a brief look at the code seems to reinforce.
> 
> Maybe we can relax commit 03aa8e4f2732 to still allow faults on these
> DMA pinned memory and use the faults only for task placement.
> 

I'd considered the same, along with DAX mappings.

Although that might cause other performance regressions.

There's a lot of space to introduce huge regressions here.

-- 
~Gregory


