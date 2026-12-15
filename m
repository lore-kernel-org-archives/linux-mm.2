Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id C2B48606A32D
	for <linux-mm@archiver.kernel.org>; Tue, 15 Dec 2026 12:45:49 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=clyso.com header.i=@clyso.com header.a=rsa-sha256 header.s=google header.b=WyUskwF/
Received: by kanga.kvack.org (Postfix)
	id DB4C26B05B4; Tue, 15 Dec 2026 07:45:48 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id D8D326B05B5; Tue, 15 Dec 2026 07:45:48 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id CCA1B6B05B6; Tue, 15 Dec 2026 07:45:48 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0012.hostedemail.com [216.40.44.12])
	by kanga.kvack.org (Postfix) with ESMTP id A6C286B05B4
	for <linux-mm@kvack.org>; Tue, 15 Dec 2026 07:45:48 -0500 (EST)
Received: from smtpin19.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay03.hostedemail.com (Postfix) with ESMTP id 2C15EA06EA
	for <linux-mm@kvack.org>; Tue, 15 Dec 2026 12:45:48 +0000 (UTC)
X-FDA: 85546189176.19.B913095
Received: from mail-ed1-f41.google.com (mail-ed1-f41.google.com [209.85.208.41])
	by imf26.hostedemail.com (Postfix) with ESMTP id C61C914000C
	for <linux-mm@kvack.org>; Tue, 15 Dec 2026 12:45:45 +0000 (UTC)
Authentication-Results: imf26.hostedemail.com;
	dkim=pass header.d=clyso.com header.s=google header.b="WyUskwF/";
	dmarc=pass (policy=quarantine) header.from=clyso.com;
	spf=pass (imf26.hostedemail.com: domain of xiubo.li@clyso.com designates 209.85.208.41 as permitted sender) smtp.mailfrom=xiubo.li@clyso.com
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1797338746;
	b=13oyTlv1dI1F+Tug2AFnnkbst50lYtfoDxAQ+jG3gDIzV+Qt2DG+fW7cRBcNSOVgCUk/09
	pygsHu6/layt5Q0Z38c5PoLGnzbyPTzeXdV2CxP8o0mOCSbyZNqexD3rJ3N059ztEzVUCp
	dsDkqz9GYpB+uHMoB6gownB1jxqn6wo=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1797338746;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=UpcSK47SKQ9Jm7XXG8jYI16DQH6Nfa7xeg1ykRqzMSg=;
	b=ICYkfd3HRuGQqqtTKSG/ZKIQpDZxScxM7A2FZlSqduTR5nnG3sgGHxw3uwv16AnXOcYCMi
	jcudWFSm8qNL00nMnjtOqaBWVBaNiasUC5tYqI1QedT7k3trurVVuv/IZbVNDXZJ/CIUZz
	XiFXZELNMKIBssJE3B53dz45lQqF3cU=
ARC-Authentication-Results: i=1;
	imf26.hostedemail.com;
	dkim=pass header.d=clyso.com header.s=google header.b="WyUskwF/";
	dmarc=pass (policy=quarantine) header.from=clyso.com;
	spf=pass (imf26.hostedemail.com: domain of xiubo.li@clyso.com designates 209.85.208.41 as permitted sender) smtp.mailfrom=xiubo.li@clyso.com
Received: by mail-ed1-f41.google.com with SMTP id 4fb4d7f45d1cf-6c3755fe71bso1026031a12.0
        for <linux-mm@kvack.org>; Tue, 15 Dec 2026 04:45:45 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=clyso.com; s=google; t=1797338744; x=1797943544; darn=kvack.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=UpcSK47SKQ9Jm7XXG8jYI16DQH6Nfa7xeg1ykRqzMSg=;
        b=WyUskwF/zcFb+n1PRIYyHdnV0JlkWhxoAvMz7/LoMGJRvfNLPBX7at1NvpLC/T3Yim
         t43rjSndcWxf596V3y/vO7XxND0uDQp23AuBh0FrLsmLzgvaRQ7knON0Py67p4/8D8xE
         iHwLS8rAjTIosJnLlUJb3DCN2vyN57Y6jwrYLVPc/KRZih7WK24JVloMTK5FlQhndNZo
         ZP47Th/Lwbwgc6cebEmKNLUBuEP4hSp2iaaLb7Uk2BYwzcGzYdS9s2rKwgbkeU1Hy0jp
         //A8ZEdrqloVMOI8baIMDEOA6TW5Gsrn8tHdaT922Yu/5aXd/50VaLnxCNAtER9oZg8J
         TcwQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797338744; x=1797943544;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=UpcSK47SKQ9Jm7XXG8jYI16DQH6Nfa7xeg1ykRqzMSg=;
        b=2nu/ziNAWs/nY3PXTvLX7Klc1mCvgrqUZnYuKHzLfvw+85AW1W8onzWYmP7EvvdFGQ
         SHohBERzoQTKEV4mpF/kbNplGsKUalaawQ1cpP+1za5F+SlzBVlzDM35+m72XVf9E5Fu
         ZxcQgGID0vrcxcA9AIQF6khW277y46al19MxwjXATMLt/yI/GJkWU26Gw5eCzmJNaSHl
         TLST1N6WnfVCkN7AcWv8IYQd7tQGvzBV7O4/4DujuARh9HifaICkM1iXNn43r0xBgR9x
         FaH/QCZpZg2ycXFbMdQnU1RAajJk9KCia2Y8fIX9jBi6GNhk4ACb3Oya1aqyqGgoGk9r
         MxwA==
X-Forwarded-Encrypted: i=1; AL+hErFsJ2QTX3DoApzabKjaFQETR1+654pj3ChmIPgQK/fTbXKF1ezFOMx5TUR+KxtfoQ44/N5OMP91Ww==@kvack.org
X-Gm-Message-State: AB4q+uHs4u1wDwgc4Oz4yDHNqGb3C0rQeztNTKc5Pw3UTRJ9qXjwP1aq
	atawIt7zYt3uCfMcPn/6CJ92Jv/YY9e+82H9xykYA/IletajE4pHLLelTFJ1F0C8coY=
X-Gm-Gg: AZFdTZehkHNNijQyUGUnClhyDipb0x+29jwQVPfjMmX6ks9wXgDOiJ2Af0qxruHhqmL
	gYOfi+z6d207bbcwj81CxGnYVSlbEaSSEFcgf/J08oWarhOgUmvTY/BS8oMcr8eho63RUfNc6hf
	GpQWWk4Gts6hmGojV6gSm5T2App+Dtd8E29aXQCSIejUS1fyV3c93dkEe90V8Megq1Cphesorxd
	LeXoT87f2PfYkw4B26YL7IHWgUnX5OaKdJG+bSge7P3xHxpPa+J8HgFaUDxKCVg8I7QSrXU/mNh
	o6WFvEKJqN64ahXRbvZlTL7CMKWw2rB3DIekQBxCOHxoO8jn6zXOm/igAXzg4Kc9STBpKf9PyuS
	LN0dai0pFlOKIAd6TwyAF0nBJ7Kw2V752RU1IZ2xGdNp06fV7pDizf/ohhO/3kPkuhEED6qRHE9
	tI0y7zSTgC3BmSBlnX00oS1mSLFIgGRZ9AVcDrwiT668IBUJy7Ls425htsuSSCE0bemQ//x/wDA
	P4IaCy4MsZY1/KDfTtEKNorPF8ysJsIy1NvnlPkusX9Zhs84bHvzZlznUTEHPlnvV26Yxn6UgQ8
	yp6kpM+J1l1LyTJTakXmajLQG4KqGTp5c6sbAWz28Mh0sd/10FqHBfVue+ogN7kCxZlVmZpvzcS
	X2SwAyXxMzJjh9npfBo2S2RuWW86lrin6jjfMkh7fhBcKYLcJ4gm+52pNMcUHZvxFyiL5SQe6Ih
	rnBJGaFuM=
X-Received: by 2002:a05:6402:2b91:b0:6c2:fca6:f8f6 with SMTP id 4fb4d7f45d1cf-6c3c72294d2mr5659362a12.37.1797338744112;
        Tue, 15 Dec 2026 04:45:44 -0800 (PST)
Received: from ?IPV6:2409:8a20:4a10:5fa0:dc29:db57:722d:e0ce? ([2409:8a20:4a10:5fa0:dc29:db57:722d:e0ce])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b9351d7715sm3713480a91.3.2026.12.15.04.45.38
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Tue, 15 Dec 2026 04:45:43 -0800 (PST)
Message-ID: <0d4cc3b9-6a17-49ad-ac72-de6ea769f0fb@clyso.com>
Date: Tue, 15 Dec 2026 13:45:34 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH 0/2] libceph, mm: remove the last users of
 __page_cache_alloc()
To: Aditya Merchant <adityamerchant08@gmail.com>
Cc: Ilya Dryomov <idryomov@gmail.com>, Alex Markuze <amarkuze@redhat.com>,
 "Matthew Wilcox (Oracle)" <willy@infradead.org>, Jan Kara <jack@suse.cz>,
 Viacheslav Dubeyko <slava@dubeyko.com>,
 Andrew Morton <akpm@linux-foundation.org>,
 Suren Baghdasaryan <surenb@google.com>, Tal Zussman <tz2294@columbia.edu>,
 David Howells <dhowells@redhat.com>, ceph-devel@vger.kernel.org,
 linux-fsdevel@vger.kernel.org, linux-mm@kvack.org,
 linux-kernel@vger.kernel.org
References: <20261214041917.2370-1-adityamerchant08@gmail.com>
 <1659c2d1-d80c-46ff-a13c-361ed547d01d@clyso.com>
 <20261215112346.12098-1-adityamerchant08@gmail.com>
Content-Language: en-US
From: Xiubo Li <xiubo.li@clyso.com>
In-Reply-To: <20261215112346.12098-1-adityamerchant08@gmail.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-Stat-Signature: 9f13m8cei1ghzz6nst4tjjwz6fxk443u
X-Spam-Status: No, score=-7.5 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,USER_AGENT_SANE_1
	autolearn=no autolearn_force=no version=4.0.1
X-Rspam-User:
X-Rspamd-Queue-Id: C61C914000C
X-Rspamd-Server: rspam07
X-HE-Tag: 1797338745-910580
X-HE-Meta: U2FsdGVkX18Jh9TYAEBggyjEriobGOtKfsJjyUjqwJLLVcGWbP9WjmYxuv3ObJ23SB+haq5QGa/HO/eVoPVm5i0XzS/mM/m+gVGR89RknOVIQOoxH4dINs4VoObAEopJI8iMwBBqIrrMpJs8Vk0GiqCUssCAuK1oj6ft0AebGVQaJBrFqMDtNFdLjX+i7iGzlGkII+M1VfC2bQ4vdW+zncUuyWY4KFqUOmeuazRM9/aZaoKfrBSJBkgol5fXtYS3XrWMsQRc2KLY7BgC3rcYLP/mrcjUzQCm9sEvV2GZEmNIW1VDLcUjAEgK1cPncUO0gqIpGM8IL3N+12oVz2QKuPcu1xmx9j1CadQZx9vLnEfhYmsb8zDUzr9Nm+EmMNtT0NV9HwfKwYQA1SsJS/yuGO3nVeRa7WR5D7J023u3oYejKZC2GsvBrMh8l2cJwfVJixz72/4oE9nS7iKz7tnhO/gyzSALgngVIhe1LvtNL+ca6YG2T9nmdJayWGgBVPOpGjPpJ+KTEsVG8PDB434ml4EB9+Z0JzIwT4HD8ID5z70RxeBf+HA8Za6n4C4Boj9ZEUxb+jTj3257Ep/8yRg8CHG6G0Gt9eWBiEakLpMDxzdZXE9fTVPkUCf3iKOjeqiX4qstSeWPApxJN4zIko1/UYhE6BdrQRpfUiPLxXFcfbaycbRovymoj/6tWCtFhhJVguHXGqXm8LDTGOb+eHMhlSdRg2dqZCYXIH5P5Y2c7fucnyyq0ShgKaOI7Yk8KuPrEhtjwKxclU56Sk2WP70A/B1iV2UIvM71FHpO3Klv4MlxNx5l5a2soiePVxmOEVhEoa0U4lloZ8OfytdOxF7q8xcuLqiVSTs+UUx7+6H3WqY3Xgu5sZrg4WCxgyq6jBrAOxqI1qr2MH5846/WEhznOEjGeWgVJ7htvjmMxxbp9mCuG8HKRS4IM56RukVHfvUbik8D3+JoM1aOtnRAbpM
 uAumxdsy
 eC5usdtVSr7PgmU6eMCCFHD6m7mhD+2GJyEfjoMDPm4rbIhmM3zUEyT1eP/SJ2EDJLbWvrLx5j/LnUhy8z1XF+K9SXm3LXj9E7xz4qT1uDenntSvTDsF8/AFJUKDKMrR8fkSqdV1W/rGuKPUi+65scr3bNgFJHNa73YZT8vHtn5J+5tDz0MejayiWhYBcVGk/8lWDfeB6aqfdSS7j/6DshnQX6SFGYO2kEDnuDnoh0+3xkGmm2AsQNjRAdDFw0+S1ubuW76iZHY/UvbVdI1hqU1ucHE4M5EGk2n0MI0968VFQ+zxLbWY9Nd18gPuX93qdu9Bhlvf7lZvSySmaN2vynlUTpinKXTMn57G0+95eG1cxfeyW72z8LwFRjKiLeJEJNfF+SS8dfrfhM7eIz2YQnHCR6Djv06aFpoWcZ80TApnQetYbZ9vlr7s0F3eJTiQonPIhLyQgZslPCdyHgIghJlrlTCcWTJGT1QPthbcrGweM9kVfxTUb2sLKSqVuIINOmSCrkBhtSRvIsYDQqZLqBUJacbFoVf+3+KRAeIZHI/3Cgp91WTt/QI9oDko1TKIxVRqrG5NKosTafHMLYxd2gFjBsmT97CxiDVg3PAk783hT3YMOx/mtbMt+niDmyTFeZ4ft
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi Aditya,

On 12/15/26 12:23 PM, Aditya Merchant wrote:
> Hi Xiubo,
> 
> Thanks for testing this on CephFS and RBD. Holding the requests open
> so you could see the pages in /proc/allocinfo was especially helpful.
> 
>> You could drop it in the same patch, but I am fine either way.
> 
> Agreed, <linux/pagemap.h> can go. If a v2 is needed, I'll drop it
> from patch 1 and carry your Reviewed-by and Tested-by on both patches.
> 

Yeah, since the sashiko-bot also reported it as a warning. To be safe 
it's better to send a V2  to address this.

Thanks
- Xiubo

> Thanks,
> Aditya


