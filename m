Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id B1904606A327
	for <linux-mm@archiver.kernel.org>; Wed,  9 Dec 2026 21:45:19 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=chrisdown.name header.i=@chrisdown.name header.a=rsa-sha256 header.s=google header.b=dza+D/RJ
Received: by kanga.kvack.org (Postfix)
	id CBB596B05BC; Wed,  9 Dec 2026 16:45:18 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id C933E6B05BD; Wed,  9 Dec 2026 16:45:18 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id B822D6B05BE; Wed,  9 Dec 2026 16:45:18 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0017.hostedemail.com [216.40.44.17])
	by kanga.kvack.org (Postfix) with ESMTP id 525816B05BC
	for <linux-mm@kvack.org>; Wed,  9 Dec 2026 16:45:18 -0500 (EST)
Received: from smtpin02.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay01.hostedemail.com (Postfix) with ESMTP id D448D1C3BB8
	for <linux-mm@kvack.org>; Wed,  9 Dec 2026 21:45:17 +0000 (UTC)
X-FDA: 85525775874.02.CDD9531
Received: from mail-yw1-f176.google.com (mail-yw1-f176.google.com [209.85.128.176])
	by imf26.hostedemail.com (Postfix) with ESMTP id E68F1140006
	for <linux-mm@kvack.org>; Wed,  9 Dec 2026 21:45:15 +0000 (UTC)
Authentication-Results: imf26.hostedemail.com;
	dkim=pass header.d=chrisdown.name header.s=google header.b="dza+D/RJ";
	dmarc=pass (policy=quarantine) header.from=chrisdown.name;
	spf=pass (imf26.hostedemail.com: domain of chris@chrisdown.name designates 209.85.128.176 as permitted sender) smtp.mailfrom=chris@chrisdown.name
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796852716;
	b=s5WwoehXhsgw+xKR6o8ToQJvkQb9I+q2lYryPYeZ9h0Dw5O8sGSr6We40WyBVNGBb4SybV
	49h+SY/J0gXUeUBurgBuzgJfhrFM6j1GTjhKa7uaX50EFzPlY8M5MYAUsfSV9fN6Vnccp9
	/w1XxhHWIuLMzyu8YHQ/lwyBsuvejM8=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796852716;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=2spvMWuUKu2hQlOs8cP/95NdOuEvMB4H3QygIr8bXko=;
	b=k2Q+RpQrIzQne+/NwFwrfGHKNJDFHwfaQF0c0x7eLGmXXMydXe0ICQPA5h7EbjiRyezo/t
	eljDFWfNulBSlWmqXkFfth/B16znMR4GIlnGHiTHm4MWcHF4E+nG1OATqXVdiWNYO7aMFC
	3sgCDVOV/vjKE0hAIpXkflmcsW+LAWc=
ARC-Authentication-Results: i=1;
	imf26.hostedemail.com;
	dkim=pass header.d=chrisdown.name header.s=google header.b="dza+D/RJ";
	dmarc=pass (policy=quarantine) header.from=chrisdown.name;
	spf=pass (imf26.hostedemail.com: domain of chris@chrisdown.name designates 209.85.128.176 as permitted sender) smtp.mailfrom=chris@chrisdown.name
Received: by mail-yw1-f176.google.com with SMTP id 00721157ae682-8b10d24345dso11975937b3.3
        for <linux-mm@kvack.org>; Wed, 09 Dec 2026 13:45:15 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=chrisdown.name; s=google; t=1796852715; x=1797457515; darn=kvack.org;
        h=user-agent:content-disposition:content-type:mime-version:message-id
         :references:in-reply-to:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=2spvMWuUKu2hQlOs8cP/95NdOuEvMB4H3QygIr8bXko=;
        b=dza+D/RJxHX36ERWPAptAjdzANtuYXMq0E+UDjB9rqbL2atka3H5hBTjgMxoIc9K7J
         IPj1Dzb2ZW523wnJ5UiZ0mnuiB8boFUZvxH2IWRsdQZpzP0DhWd9Zr9sj/0S2AAswBop
         PNOrfPyOxKqueIBt9SpcWdzIhaieDP+suzUmM=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796852715; x=1797457515;
        h=user-agent:content-disposition:content-type:mime-version:message-id
         :references:in-reply-to:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=2spvMWuUKu2hQlOs8cP/95NdOuEvMB4H3QygIr8bXko=;
        b=aixOQ33dR/bkVdQXhhcHUNiDr5dlsqbL5anWTKdXpwVaKaglvNtk3v8VDBSdWXKDzv
         9ybwk1t8Ww9jicIaDoIP62Y47lSbnYqpLElPhlBtwH4RGsIReiLRazc1XoIhDeXFEglf
         8tVZXvYBF8tWFtATQJl/Qyh/nzEchzeX6fLNereQS2FKLQB2OT5oXsgwdtkF8oF7+7Xh
         hKAzKdsh5rM+S0qqKBEh+pSyB9W78OrgftfBHOtyYFymdWyikR4Q6Os3Q4kepDAeghS6
         3cTqUO5IOJqW6uK9F4SMrdE9odX9toFd40nTKVA2G/pEehuWoXOrclYuiOgJwQ/0BSsJ
         zX+Q==
X-Forwarded-Encrypted: i=1; AL+hErGF4xJMpubybMBBGfqe0L2X/WO3XeTWQ5RmftTGgYsd6yNg2cbPhibnSjmxImIEiqv61F1PYzD1dw==@kvack.org
X-Gm-Message-State: APuU4Z8Iwc50Js9V6aoFoukWUpXnobQYyOh6jTJo5W1rJretujhCLZzH
	Z1QLDkT7BEEfsUyOpjmnOwIguPaemfKWTCiOu08jU15zqwndHNOC4h8voc+W7dnRKDg=
X-Gm-Gg: AZFdTZcE0rBbIN0wMPyet+RKRi9tYO5ApVIkWjaHqlgtDvT5YQ5MdieRJv0RJy980ug
	xifdMuxInEak8gcOpBKT5IGce5hplV636ygX+JGze0IN4EwpGm3G0y14JpigXcdgUwlgSrf5DGX
	0oBWOkWyllWP+d61FFp94wEeaIAPNxBiJKtK85XHirQBjrmNoH4Zt0dgW0tZIAAWvqrvbsihaDW
	vWfYMMxFyQyCQUUb6/IiJleiizhu4yWIQbTeuWmtw9czKYg9njj1BDp/tDSmNldQvaodGCNNjU5
	OvdaZFROmtb0bCudWDdXn6dE2cmtfY6tkhatGaccT37ZpV6XLD0BQB0qsoONwrFdtuDEewBVJuz
	j+9VTsGlaaPPlu+QLJ9r1gsxFMd1rU2h8fW/+1iSZNLk4LKUfBQNm/DQsTDE05kqcPmTccROji1
	QKtgpQ/uWo99WUOt16MDBfW8Ti4Hf88/Zlr1pbngSnSpPg68wRPbul9uWanynbR4lJispqqc8mM
	M/NM6txD1SZfR/qCNETtuscTuHZIUyPbLsYCk7kWeVHmH7D3dcmRFqKc/VYDWT3dsYJLtODa8rf
	QSZ50+J6sWzvQBJ/ag07ICi2+Zlp4B6IpWnYbCEIAt3S3BNYrxOgNNSsjcrgCt91HAQmMhsgx3m
	Fhynzp2xjpH3fIiTBu2n41Zub9AFfv82if+/xCPq/HqIEenjwN1sOfagHFk3UldNWmKJ8ur8TxZ
	wxfOrFFPuAQZ8Fy1rzx3K1kB2eI2zNHqEQOnyG7H5rtWqP8Z/wdBx/IGpgl3B3bllD1OPooPS4u
	CQBQHNr2rsTE7vVEFU=
X-Received: by 2002:a05:690c:e3e7:b0:8b4:fa71:acaa with SMTP id 00721157ae682-8b735a461e9mr22545727b3.17.1796852714795;
        Wed, 09 Dec 2026 13:45:14 -0800 (PST)
Received: from localhost (c-73-207-185-9.hsd1.ga.comcast.net. [73.207.185.9])
        by smtp.gmail.com with ESMTPSA id 00721157ae682-8b7364eb5fbsm15674747b3.6.2026.12.09.13.45.13
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 09 Dec 2026 13:45:14 -0800 (PST)
Date: Wed, 09 Dec 2026 16:45:12 -0500
From: Chris Down <chris@chrisdown.name>
To: Joshua Hahn <joshua.hahnjy@gmail.com>
Cc: Johannes Weiner <hannes@cmpxchg.org>, Michal Hocko <mhocko@kernel.org>,
 Roman Gushchin <roman.gushchin@linux.dev>,
 Shakeel Butt <shakeel.butt@linux.dev>,
 Andrew Morton <akpm@linux-foundation.org>, Tejun Heo <tj@kernel.org>,
 =?utf-8?q?Michal_Koutn=C3=BD?= <mkoutny@suse.com>,
 Muchun Song <muchun.song@linux.dev>, Harry Yoo <harry@kernel.org>,
 Shuah Khan <shuah@kernel.org>, Shuah Khan <skhan@linuxfoundation.org>,
 cgroups@vger.kernel.org, linux-mm@kvack.org, linux-kselftest@vger.kernel.org,
 linux-kernel@vger.kernel.org, Vlastimil Babka <vbabka@kernel.org>,
 kernel-team@meta.com, sashiko-bot@kernel.org
Subject: Re: [PATCH v2 1/4] selftests/cgroup: wait for removed cgroups in
 test_kmem_memcg_deletion
In-Reply-To: <20261209105519.3155944-6-joshua.hahnjy@gmail.com>
References: <cover.1796765403.git.chris@chrisdown.name>
 <1472e6e838629cf2cb1241095d895e772c01fe54.1796765403.git.chris@chrisdown.name>
 <20261209105519.3155944-6-joshua.hahnjy@gmail.com>
Message-ID: <axnL6JvXz9-1dVEX@chrisdown.name>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
User-Agent: Mutt/2.4.3 (cc9e3943) (2026-10-09)
X-Rspamd-Server: rspam11
X-Rspam-User:
X-Stat-Signature: jfqqk1anm9eb66qxuwy84jhs1rb4zm7d
X-Spam-Status: No, score=-7.5 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,USER_AGENT_SANE_1
	autolearn=no autolearn_force=no version=4.0.1
X-Rspamd-Queue-Id: E68F1140006
X-HE-Tag: 1796852715-752300
X-HE-Meta: U2FsdGVkX1+yxO79NQmO904fHxb6j5nwBVesuVHkFcew474SZhlBppv8fpXCMNbMB2EL9L+6d/gx165SBxZO74ke9psEQyPR9rFPKXVeeVVmYPBGskpI61liZ7nxI/HLOMDfEdi7fmw4EOaNs8Ujy/RiHhm05m6bSmHq7gi8bd8bCQ/DkQUs9LmfSizEkkpsnFbOocAuYFyZkaoEIIubQK+Qu15TfxsYPtdQofhBLtbLsBchnPBh73uBT3cGRdlhCZT5ujvI1dZEtT/VfYq4qHzTlxzhCDOaATMoatECOuQvOqVCMMiLHHxVaQChiVZ4aQm991S/7oecTXpnkBn3o2E7PBRPJrr3vKAI7K0M2lDD6AD22URLcNEl4AzrtrrhZDH+b/M26Ns6ohK61EaVbbuifUTG4RWUyZL1Vq5fVAdsax4bYGg1g+ZCm5xXdQLfgFN08u/6qLI5Hc6Kx/cernjtVUv6Y/1YPQMvSadQzpIiTRqSCl8vImwuGSESG8wT+Gl0/SuWlL4YMwikSm3t8cP18LT77PJVpZ4GALMJQDVg0uXo64O8E7kV6vRMadosEfbKUF/sFgzy98fhy5mPL8XhrPoq+dUdp1UsoYMU6sMD5G8q1Q8x+NlQWQLKP0peIX7RBfW191e0423GY/3IyLtU6/7CIET1K57oxdHtIvTQI8N0TxgCUnzO/dcYo1Db8h7Zx0UmAcAN6AzTGsdqB76G3RFZkNbcabMbpkDCocOgeLj4Lrz2HGsOU7zxGVUc1hK/B7e8LL8kz/TOS7fzTdrN2MEGA319/RerC+ZKirkNBNM00EWS9t+jgh/Cy4Nkn9KMMfz6UPZ2jq+qe7uWYQXwhnVp3bFbX9sPTPawQfoikiaVejmo4ttgeKLWSC/eqaZe0iJV/UHYMEDCNgHh1LHU8gFP0YnWtxIivnrRal52jMvfvK8Wg0FTAbdkzsLnNz7cw9DPEi+vYfZCHSD
 FGEQ1YXL
 XJtwfWnYSopRzc0PKkkc4T77cHLAf4ZOZk1MewZ7DXogCdidu9eXjAVEPCmvrce/0OkT/1/TedZhMgkPUX4hqF7ygr0pfuat3ccZfEqU0V51VJCaqn7LJXy2vh8HygC7y2WtqZ6cDOmC/AIc3txoQAiRCHBi8ztPuiPTvW74ZV3CIfjxYxqGQR8TFbAyzxRj4lLTCNQTTAGCqrA82Rn2/VAchboQRRP4rSGTP0pxYtDk48pLwo0xxRAdRVuqABhM2A7SfNfz6peNwvvS/9ROe9ngfmAHWjyvAFBO/d+EwhomgbDr7FceAs+VE3o1uSpJI1kptETDBEduG84lbVhu1LLYCT5P7qQLt8iM4HtlViQpAKd8b3/6iE7IedUD4h5bOTP9Op6ecoxkGe92dN8tFmYC5skQ0FKJxBR/PruuOaYOynydBC0yVq/4KCS71dZ9PuXgCbHi+H2GedFPFDRxrVSt0bm58OuaRej//mao/distkzjaHn3MS0BUs2YFfvM1nKYkp03J3E4dIK82KDe5hrWYFozKtmEJ4+xnPkfJGvuGbwxtTbLzZYmaCzRC3DNIC52Ax3Iof6ykg2KmVyafY8uX/70w7RJgrJNs7oYOuVn8i70+wxqSoiNtmvyFhygOnZnKtBq8nTmv4xs95slUtzm0wmna1+fA4T+ZcHeKJI79Xo2rPYSnUbbyPv2ZwJvrtY76Pk39/c2S6Q89atUSx7Ctw1GfjqQpneijNMTAmMPYfoK2LDMG+fmKmrn60qRiUeyMTuP/xFkEMQ06Ayxpq7bITO61/BOZX8K2k8xaKm0FskUsXwDW7mH/tm0cidIOv/UU
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Joshua Hahn writes:
>You probably already did test for this, but I was wondering if you still
>saw any failures at all with this fix, but also with the remainder of
>the series (I guess they are kind of competing forces?)

I did indeed, and it doesn't fail at all with this fix. From another quick
run in a 2 CPU guest since I seem to have misplaced my old results:

                                         mm-new  with the series
    old test failed                        5/32             2/40
    new test failed                        0/32             0/40
    new test passed on its second look     5/32             2/40
    pages over at first look, median        104               90

Thanks again for the review!

Chris

