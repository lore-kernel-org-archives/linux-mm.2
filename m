Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id BD0A2606A322
	for <linux-mm@archiver.kernel.org>; Fri,  4 Dec 2026 15:47:00 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=KFxYigU+
Received: by kanga.kvack.org (Postfix)
	id C11606B05BE; Fri,  4 Dec 2026 10:46:59 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id BE9656B05BF; Fri,  4 Dec 2026 10:46:59 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id AFE566B05C2; Fri,  4 Dec 2026 10:46:59 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0017.hostedemail.com [216.40.44.17])
	by kanga.kvack.org (Postfix) with ESMTP id 847496B05BE
	for <linux-mm@kvack.org>; Fri,  4 Dec 2026 10:46:59 -0500 (EST)
Received: from smtpin08.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay07.hostedemail.com (Postfix) with ESMTP id D8988160483
	for <linux-mm@kvack.org>; Fri,  4 Dec 2026 15:46:58 +0000 (UTC)
X-FDA: 85506728916.08.8D86A58
Received: from mail-pj2-f10.google.com (mail-pj2-f10.google.com [74.125.227.138])
	by imf16.hostedemail.com (Postfix) with ESMTP id 0511118000C
	for <linux-mm@kvack.org>; Fri,  4 Dec 2026 15:46:56 +0000 (UTC)
Authentication-Results: imf16.hostedemail.com;
	dkim=pass header.d=gmail.com header.s=20260707 header.b=KFxYigU+;
	dmarc=pass (policy=none) header.from=gmail.com;
	spf=pass (imf16.hostedemail.com: domain of jm5905938@gmail.com designates 74.125.227.138 as permitted sender) smtp.mailfrom=jm5905938@gmail.com
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796399217;
	b=QakjEakAz+58QBfbEsBkl+LXaRHVm1fiRGIQXF3yC3jKsSYYMifd4/seU8zC0PNCDFVMp8
	RI4cWc6ex7rAZl2xTFBtF53wUB4ZwAxfq8HKrYO38FeN0U4m5fC+EEjRhyvfuanqsuHCCp
	Ul7PxIGpiYQSGCAd19DlFKUb//Hewvg=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796399217;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=o5IrVMATEcec8mvVO11GGsuz823ksJYl+lSHQLT76Cc=;
	b=jCFLZi6IeVMzDUf3JK6d97NmmPA1G0kQW5OoxiCNtZrXNSYFgeyU8ZLnm7bBa6BImaac+w
	xbKmCuD70+jqsQKBBOadQoClfTFbu1YET/G/zIY2a8Fv6qRGdJk7v/gKa2PpUF1X6zkx+6
	t/x/91yD/VR6wfNFttOL15wQYQKva8s=
ARC-Authentication-Results: i=1;
	imf16.hostedemail.com;
	dkim=pass header.d=gmail.com header.s=20260707 header.b=KFxYigU+;
	dmarc=pass (policy=none) header.from=gmail.com;
	spf=pass (imf16.hostedemail.com: domain of jm5905938@gmail.com designates 74.125.227.138 as permitted sender) smtp.mailfrom=jm5905938@gmail.com
Received: by mail-pj2-f10.google.com with SMTP id 98e67ed59e1d1-3b3bbd46625so337066a91.1
        for <linux-mm@kvack.org>; Fri, 04 Dec 2026 07:46:56 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796399216; x=1797004016; darn=kvack.org;
        h=references:in-reply-to:cc:to:message-id:date:from:subject
         :content-transfer-encoding:content-type:mime-version:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=o5IrVMATEcec8mvVO11GGsuz823ksJYl+lSHQLT76Cc=;
        b=KFxYigU+7MudzaaEyBCxXolbaU2sdhYoiCvGFcTIf2WIs2Aa18QLC6DylMoFpcOvH2
         z/UDUKeq81TAGnSmnefB51j3safiZoHxKVKqYj6GQ6UA77DzfpxnDPER6CgQD3PCibzY
         MYl4guUUDNBIeCoUQYRqLWRoOP2olDjW+9NLW/RoXUz1Id4FbZJ1i8YrGuzd7R/gqcVO
         RfhzkpACsEi6M/nYtuDk1siCD4EaDnKjhvdsICtAVAnc0GV6Er1o+xi/QiY88A0zKisU
         Qco00BFVprkx8B+CQRmFizMEITMJefhXcJKgV6PEGwMuZjpTpMXkmLXGg+1yhCHDWypy
         bJnA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796399216; x=1797004016;
        h=references:in-reply-to:cc:to:message-id:date:from:subject
         :content-transfer-encoding:content-type:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=o5IrVMATEcec8mvVO11GGsuz823ksJYl+lSHQLT76Cc=;
        b=RYOSyRiwovUhqgotT7lBm3QgtoldV8U7OFr51qeFvpflzxnTZ2faQ2aTpm3Dl7dcea
         zGxkssOPHhZet5/LaapIO8ABVJp0xn5IWJaoCyD0i58mBKpQbOmPwQHOTQWjV4jXsE5g
         311yiezYuQe+VSZKB+Dj+nDC5y46kmoRm0f6bOy4G0CkZDbMWJEACZS9VVK/X3eJbt23
         CwR/mChNQeTG76Nm+AKUFKOxCAbrCnUTQdqO7UuO/MkUL1wZW0mrZzr8IyQgS0Jsby8Q
         R8znW7XG2h2FakQJaAla6W3og8ADE8iemaP0F8lBl7iVFsWPfkuaMCfyC6XPI9YPYl2b
         HtNA==
X-Forwarded-Encrypted: i=1; AL+hErEn0rHumvjrQSz8E2HfCWb/bceQFWC+wy4rCmCHI5rhr/b/lEjiae7F1emKiysJZhEc0fYJS3JXgw==@kvack.org
X-Gm-Message-State: AB4q+uGZTHij6Pm3a0ZnOfLYl3ujw+nE0zj7gyAqyoEV0VQ9CDtvdZqJ
	pWZg1Q7exI6Ewvzl1OzfNbEUBvyf80cD2gF1ljXUo9FIABJ/ped7pQlc
X-Gm-Gg: AZFdTZeE3Upz7Cvx/tOY9BgAr+KFjFZXVRw0AmIGRAGb4T5wo4G9aMMIwQGq5Vg6Dmv
	F1Err12G6I+wP8VDCwWc8vL3m5I04cbyGEe4pckL5kzb7VyzgccPONrBBBO4RpRiiQk0VdytzEr
	zqxjxMOG3kSMxZW6d4nFfGE6lpmLCgYE2V+c2LRskrn3Yoyou/R0prEsY9ilECH9hWbjLHx0jag
	z5kC4q1cugcCrQtQ6eDbCGzO85Y8W+29ybDjcWylOh1ciOHfdGcAbkn826myjuXPorAnBwPq+1V
	tL2tWW6uRwoFdRZCaSTWGmKDZJiLBnqGIqnH0UoxicU7uRih89lIhrZ+OecgL/O7imgEmggp8Am
	NQ109sfo7tsfSGxjhy5G6m63cLFTEMUnnAbzG1I+18SC24STtnJeU7jx9Auiho/rSp97SrOCD6I
	7iQehC59Yykebih/4z1Bd7uIIWfrgTxfQLEpF4//NRdgLfeiEGAjOb15Qbbe1AJ4w8Tqx/sntLf
	OYli6LBrvSQaabXmmoAFX/vpp+UM0dE5w9Xjm3pQ/vCFF0I3Har5vhFp8sSmqJu9VswgrY3n88W
	6RkRh+SlJ4Nuwa0lrGt2cWjjZf3CrsV1sejQwLEhB4e84vzQ9Et7HHM5N9dOxGAb4LfHdArWqbX
	vcBGyiYGfkC5MxtL0SF4GKvbju/mj/QpQ9GnYqyvaSKfqpR2m+SdEnXsoErHwDXjbB6ZWRZSKvL
	ulOhmfzO8=
X-Received: by 2002:a17:90b:48:b0:3a4:b30b:b501 with SMTP id 98e67ed59e1d1-3b5e054cedemr2248672a91.9.1796399215762;
        Fri, 04 Dec 2026 07:46:55 -0800 (PST)
Received: from localhost (n106-71-19-159.sun21.vic.optusnet.com.au. [106.71.19.159])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b5ddb881b3sm4604815a91.2.2026.12.04.07.46.47
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 04 Dec 2026 07:46:55 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Subject: Re: [PATCH v2 1/4] mm/damon/paddr: prevent address wrap in pageout
 walks
From: Aveline Noir <jm5905938@gmail.com>
Date: Sat, 05 Dec 2026 02:36:53 +1100
Message-Id: <179639861328.2.7469336170758098705.b4-reply@b4>
To: SJ Park <sj@kernel.org>
Cc: Andrew Morton <akpm@linux-foundation.org>, damon@lists.linux.dev, 
 Kyuwon Cho <kyuwon.cho@skku.edu>, linux-mm@kvack.org, 
 sashiko-bot@kernel.org, sashiko-reviews@lists.linux.dev, 
 Quanmin Yan <yanquanmin1@huawei.com>
In-Reply-To: <20261204145305.581638-1-sj@kernel.org>
References: <20261204144750.581395-1-sj@kernel.org>
 <20261204145305.581638-1-sj@kernel.org>
X-Mailer: b4 0.16.0
X-Stat-Signature: hp7ktnymy63qkzu7n558haw6fijki9mq
X-Spam-Status: No, score=-6.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_GIT autolearn=no autolearn_force=no version=4.0.1
X-Rspam-User:
X-Rspamd-Server: rspam10
X-Rspamd-Queue-Id: 0511118000C
X-HE-Tag: 1796399216-846318
X-HE-Meta: U2FsdGVkX1/03djrg2Jp5g7Kg7jumiAoAkcKkjsmtZcpyPd5wsdNGXYpDiilgLOQU/Tdz78Yh6h6+H39EFhg7ySCzPoqtagi9v+Yv6WvNG5gk7HvRivLLsYpOBKBrV61N4p4zD9RNoA5JvWaAPkjfMwY+eTmNiee7fDd18BiSqooRztJZ+Af0DCvLSoU+JoAdC+PMlkxHWkBiOwiTn0skSdZV0V5r5vL9sSAnqpvPaPR+h7jU3nb8XEiG6jmSCyb39z8ZFRoz8UKUMYvZo2iCC7cVkUITX/453JivKvgSoNL8tyBrt5Sz3oxO96TK1PxfayStH9oWOKRJT+hQn0z90S3nDhebQrWFsqNsiLC9QfgEG/WQjZ/sDAoG+Ko9bq4U6v6kwGtRTrLmcP3XmJIq5Nf+dt7egr46kFK4YGL8X7mViaXEzSDsFjpv6yDKyrbKs0AZMlotPzDPa5K7b6Q7k5TYjyll8DGiHxBgc61YURtpeNYxnO1bGE12Mnh+8PPLvkSG7IIPDSiWYQrt0JjP4vQBG4Cq2/dw5GEuLcfytyH4YPz4vf68zxaz6fS02/a2Wj9q24I44BCNy09H41vtxgREz4sVe3Zpk7QYcLSw4m4SucI7wfK6n/fJ7kKF4/mJ0qUZdykEN2nukDJgFXg6L/Uh8COfyKpkzbLyTTC6qADEMsFSMOWGUeJUT5o7ALRAhwLsAn4iZHnvugemyMHtlcIbWptpoblF6Q3v55S+k+YHkap1iTBxRBxGYdP1yCvtQgIFpUesZc091ME3eJhQWpuWiUtkCDSeGURnh47rBYtabBKv08B3BNQsuO4zSVFnRvZhe4LFZ13bj48uwgV1LPdQxWAArXb5Xoah9mD6CBPpKghkk/J5vYZD6vsdiTIWRAmk9VILrRI0358tMjtccjprcAtkp/1tmD7Lt8UvNUhAu0QTfp4TzvLUsCHtEErhtIRE15PgWDUrLGMKJH
 8giSQVQZ
 KbRUuQErAqVRpeSi3fZRAFOWNga9w1HQPudy/r27AAqfRXgCe7Qo6egEBhDtjMLvelZ7w/XOlLSeM59vPAzD+XUCocAJh1lgUJscSTLwGsRJKY2QoGW+cd4fxq0NumpwDAM6AoCm+J37SpPhQSCWTw6CsFh82sv6GbB/xTjWaRsEH9pDPXa4ZnHIVNBA5lHoo/qXIjUbjFMgOvSGZDWplGsJzzgcgxxLlmVU0RFeU5AzEVLo34tGM3/X+XUUM4tuyiNTT4p1FJ1A7vI0jYzlZglnIscRodiRbZePCuj2Wk143ZdykOe+BpSnHk0p2V54oVSiFZVPGni4evQsFgvLenz9Er7dKF/vDiDVbx6XZm9ZM+dxP5mLMC0f8y02Nj4565NNpwwavOqM9py5S8nwJjGbNDrVkHjCICwde+BZ7GXsidSjbxhg9mm38fZgMKegCDYnHLmAQjxRursGspMQ4V1uWrDCjqAHHTZUDEZG3AMMvYJP0Eb969GfFnhH7HSWZ4qeg20qFIQv8ju876uyprySJgBWJ5KED2ur112e47V3WPVib5py/FvtKVwzmxxM5UhV0sTcSNBSUC6/Y3QZoBggDSrNS5COtH1PKr82ZSau+qYDnA8QUtRD3WV510QJfpgJyskmPvgnRWYbIwSld3V0B9maJEHetDusZ
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi SJ and Kyuwon,

On Fri, 04 Dec 2026 06:53:04 -0800 SJ Park wrote:

> Also, seems this Fixes: is wrong.  The issue has started before the
> commit, isn't it?

I thought maybe this is the right tag.

Fixes: 57223ac29584 ("mm/damon/paddr: support the pageout scheme")

The original pageout loop already advanced an unsigned long cursor by
PAGE_SIZE. v5.16's debugfs init_regions kept the supplied end address as
is, so the cursor could wrap even before addr_unit support. What do you 
think?

Thanks,
Aveline Noir

