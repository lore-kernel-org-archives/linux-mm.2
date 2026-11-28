Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 797D8606A31C
	for <linux-mm@archiver.kernel.org>; Sat, 28 Nov 2026 18:28:25 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=chrisdown.name header.i=@chrisdown.name header.a=rsa-sha256 header.s=google header.b=oVz8jOSM
Received: by kanga.kvack.org (Postfix)
	id 3C1FB6B05BF; Sat, 28 Nov 2026 13:27:57 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 373B36B05C0; Sat, 28 Nov 2026 13:27:57 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 288866B05C1; Sat, 28 Nov 2026 13:27:57 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0017.hostedemail.com [216.40.44.17])
	by kanga.kvack.org (Postfix) with ESMTP id 8E4916B05BF
	for <linux-mm@kvack.org>; Sat, 28 Nov 2026 13:27:56 -0500 (EST)
Received: from smtpin21.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay07.hostedemail.com (Postfix) with ESMTP id 1B39D160725
	for <linux-mm@kvack.org>; Sat, 28 Nov 2026 18:27:56 +0000 (UTC)
X-FDA: 85485361752.21.A9F79FE
Received: from mail-yw1-f175.google.com (mail-yw1-f175.google.com [209.85.128.175])
	by imf10.hostedemail.com (Postfix) with ESMTP id 31C25C000D
	for <linux-mm@kvack.org>; Sat, 28 Nov 2026 18:27:54 +0000 (UTC)
Authentication-Results: imf10.hostedemail.com;
	dkim=pass header.d=chrisdown.name header.s=google header.b=oVz8jOSM;
	spf=pass (imf10.hostedemail.com: domain of chris@chrisdown.name designates 209.85.128.175 as permitted sender) smtp.mailfrom=chris@chrisdown.name;
	dmarc=pass (policy=quarantine) header.from=chrisdown.name
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1795890474;
	b=luj47nW0MFAGPdqN7nULtn8sqioViueT/7XhM+znKQapdc6ZByuSJ1LxHrFjit+PKUHvSC
	KQDm1LIaVJ8RTrW6yy1XAwcqJ+VHfOhNDLVbYoopk2aKjePnxZOKrPdcZolY6da1AGmnpT
	usBd5H7RJpzFzbTHfmiubM/x6Rk6sP8=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1795890474;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=PW6VqNGtt0Xn7Z9rDv8x1cEDI/qhpG4GN81tYMe/l/E=;
	b=d5XdxrgPchSYO7TnKOqs7l1X39fCEVAnhSyWWUDQrrcCNqt2QoR1XjVizLnea59jsUSBOp
	z1lHsCBvBSYi1nb+hiYL8/H1XblLXUuATf7A4D3099ZqthR2isAb/BcmTw4edQghs+srj2
	0R9ueNFX/fm2uDJ5gXQ7NgVvVasAahw=
ARC-Authentication-Results: i=1;
	imf10.hostedemail.com;
	dkim=pass header.d=chrisdown.name header.s=google header.b=oVz8jOSM;
	spf=pass (imf10.hostedemail.com: domain of chris@chrisdown.name designates 209.85.128.175 as permitted sender) smtp.mailfrom=chris@chrisdown.name;
	dmarc=pass (policy=quarantine) header.from=chrisdown.name
Received: by mail-yw1-f175.google.com with SMTP id 00721157ae682-8b2d14968c9so86184417b3.0
        for <linux-mm@kvack.org>; Sat, 28 Nov 2026 10:27:53 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=chrisdown.name; s=google; t=1795890473; x=1796495273; darn=kvack.org;
        h=user-agent:content-disposition:content-type:mime-version:message-id
         :references:in-reply-to:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=PW6VqNGtt0Xn7Z9rDv8x1cEDI/qhpG4GN81tYMe/l/E=;
        b=oVz8jOSM/1+SoBdoJfdpM9ntK3uOfoHGb/Vq72d1R46U77gWOCyQrJ9qMsb5dnMbFC
         bAnIi7BY7Z5lnr8e4UTcFu10DPS39qQPx0J84byW5fDwuYQppweZyAgdgDlKi91SvYua
         UKi2ovKmGN46SvwCVd2BMO9KtRvaN/vYw+9x4=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1795890473; x=1796495273;
        h=user-agent:content-disposition:content-type:mime-version:message-id
         :references:in-reply-to:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=PW6VqNGtt0Xn7Z9rDv8x1cEDI/qhpG4GN81tYMe/l/E=;
        b=kKX5GHPPPxQMU0xxATzhg1D/5amxmT3ASO6XL5sNVzKq1teQ+ttwC6almRKGIMRkss
         0ROvAOha2DTtVwRGiy/RycyWpArQ2GuVRkrRH5e+LHe1c142gHnIHYiGJTmiNKSIfpHU
         kNAz5Ues+872M4RnZ82tPX3F6WaWcuVX32Xe+7SEFrBgrShVVDfMqm4vHBLOpO77BuWr
         6/ABVfb+mNBXZ1jk/GLLA7m+dpUC2vK5i3brvlc7Qj+w899ieZG9P8tuBxI/jBf+7u3u
         6iR5kVmQOHC0cNZJnEpEIPTn7MZkH0AX7l3yUzJOVjx1r9W8hnQi49Iw3XNqLcCe3zSc
         mu1g==
X-Forwarded-Encrypted: i=1; AL+hErEF0T7mtVexbRf32ujbGQJyTOiugKG5HgjpR0Uk67UpCjZ5nHRyHuRfF/FrvvD4lxSAbOH/B5rDDw==@kvack.org
X-Gm-Message-State: APuU4Z+CZrpfxbyii8/DD5QDoMkwl/C+J/g96wHSfIrwUaUs9jK1fQpM
	KFgNcdRj+FvUBgsC6xA5naUkOO5jN7k1t+e0XyMDUfcIYIYvTK3jQP/camQWWK/fiinXM7FRJB5
	/Ff8O3QU0S9U2393iqA==
X-Gm-Gg: AZFdTZdIWDWnFK0JACyzgIPqvg0gqO1ADepzITwN2lUtNirKfr2E1MmAOiTnuCOmkFD
	CCddqHE/kcA5YjdjaFW9hLs9iFOECOZWlVUrYooTum7LK+N+Kh068+Sm4+QioNDVxfQDRvrUFem
	9Jh/p2FsOvo+AsywhZOrqzYgr0fHeQHhtVuxOH/c0Ubo9b74r9UF6RAK3QuJJJwooP0G4ZnU1Q5
	ynjHFsbNKwAyusSjCHH3EiqYpsQuwgBACJtxUA+bntw/YI7DwnMhwi2zzFM8+a4nT47PUmPkypX
	8YCcBOngDlmVFD2f7DC463IBFArkVI7KHw92yhRCfMzLhGtqMjQJOnXXgD7KEJFQRtgM+jdKY6D
	D9vZtaOTEzKqTTl63OOZZp+/NQPggCKxGHb5ffFYAtE4YDZ+jRJqo2EQ1X9f206kAhnI7oxtQuF
	2Plzwk/8H+BkDCeU6aT05xAC4XsiFvOShEd6CHjgMUZAP1A4gZ4GwrYxuiG1nebl1qddjvN+6lX
	aMWSCPDU+ocFVWiOlciVDk89Rt+wFoZge/zWp+amI8zgQG4MW6hgoEgk9G6naF+kvx1LrSAc5OK
	ztvB5cKV3/xI+09NDBfT1pEFvdW8/Alb7+WQ8zZARjVYTWmfPboTCj8oQX0gQkeWIrRzUizVrMh
	HJU2ZHY9x1/ClQji1tsVgdUfaEeQT59xnk8JV36CmscQz+BnSJkRgGfEQ30ZiyYt0ALXR3x7cxw
	4xkiFjflU36M+zY2YIFJjYrwYHmre4yTBKmCfKq0jSrC8/vfw7jJlNb6BOtS9D6s28gZynqza0w
	tavZelroQeOxG6RSwSfels=
X-Received: by 2002:a05:690c:6213:b0:8b4:dd2b:10dd with SMTP id 00721157ae682-8b52050f0demr78249287b3.64.1795890473377;
        Sat, 28 Nov 2026 10:27:53 -0800 (PST)
Received: from [172.20.0.3] (c-73-207-185-9.hsd1.ga.comcast.net. [73.207.185.9])
        by smtp.gmail.com with ESMTPSA id 00721157ae682-8b5202f90casm107671227b3.28.2026.11.28.10.27.52
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 28 Nov 2026 10:27:52 -0800 (PST)
Date: Sat, 28 Nov 2026 10:27:51 -0800
From: Chris Down <chris@chrisdown.name>
To: Pratyush Yadav <pratyush@kernel.org>
Cc: Pasha Tatashin <pasha.tatashin@soleen.com>,
	Mike Rapoport <rppt@kernel.org>, Alexander Graf <graf@amazon.com>,
	Baoquan He <baoquan.he@linux.dev>, Jonathan Corbet <corbet@lwn.net>,
	Shuah Khan <skhan@linuxfoundation.org>, kexec@lists.infradead.org,
	linux-mm@kvack.org, linux-kernel@vger.kernel.org, linux-doc@vger.kernel.org,
	linux-kselftest@vger.kernel.org, kernel-team@meta.com
Subject: Re: [PATCH 2/9] kho: Make bootmem reservations visible to fleet
	monitoring
In-Reply-To: <2vxz4id3wgu7.fsf@kernel.org>
References: <cover.1794383544.git.chris@chrisdown.name>
	<c41c639fc5f453d60a265ba42a233f2ea5b48319.1794383544.git.chris@chrisdown.name>
	<179443886218.2329176.10742245280418377061.b4-review@b4>
	<20261113003059.056dd036a6546756@chrisdown.name>
	<2vxz4id3wgu7.fsf@kernel.org>
Message-ID: <awsdJ3sKM6Kq28Yi@chrisdown.name>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
User-Agent: Mutt/2.4.3 (cc9e3943) (2026-10-09)
X-Rspam-User:
X-Rspamd-Queue-Id: 31C25C000D
X-Stat-Signature: efi9m5d43ip444t1zc7xieejonsdfzib
X-Rspamd-Server: rspam12
X-Spam-Status: No, score=-7.3 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,USER_AGENT_SANE_1
	autolearn=no autolearn_force=no version=4.0.1
X-HE-Tag: 1795890474-444142
X-HE-Meta: U2FsdGVkX1/mPCrj/LZvpR1GVXpkHFyLKraHUtIPh8LlFf31ZataF62x4VB0ptHzn6mE8YLvYQs2Hx2fEGzsa0UPtjlrPa/9tN3r4AN7A/pO6nwdvgz93ri0/Glba+lmazxeOFBHFgS4QkD9LC2qpocoHqguHtx+DkgxZ9FniJQaJ+udob3/jSL0yKwzvYZuENc2MCkxE3vpm0VvIwndw9BqbE3Vo9HKYeHdz+iYWRj2Yz1nZ8o3rGDmMjNYF8JOEaeUnmL/KTEfGx/wHruB9rFK+JOSzUn9BnrVqJAdlZA3kRMvC3Bh+iDv+77o9kjBleH6kOL/RO5J8gSgEPYiM3bonLW1QdMH4VmHk3MFxPS9a9w/3fI/+ohI/ICbWRKHz+4Acbu/XJJEsO9Jwz56GBOaTq3MY4ADZAtUyCq2zlCOVTf778cb9+M7Pq7Dt+RkBOoxMJUcMc60FX4orDg54/bllPbf74XNcg9kQG9EFFmqi44c+UtqBOYr8zEiUE9wf9gHAqT+2prChwOfEH1ANTw4XR7PuqhjnlJIdw/+Ovy1wmLhYgvjz/5a4iSvFZrnQs+WYOUH3ZyiVi8TXzsvLOHN7FHwHmbBTdtW75Se7L+PYNRH50l28sm1rGb4CXb3ebhnce3k5k1VOuq6lM1SCaywsYrfWCh+lovqd5VB61MsPNo5g9ip+0EY8UTilKGaiuMQQ7+LpdXBy2nRqTq5tMzH1rt0eI6adO/j6Hec982nS1icQjelkX0tnVoivq6aTn5DB48WuUoLSoOG4of2D6TzRu/lM9tYEEpbXXe8PbdCRtKJE0gin00eVatcymqyLzQ3oIHBzu85PbFECd+Knt8bsgdWlKqyhcFu6lj9bbV/jIFO1r+8Xy/BTT256J0EUoIsO3h5nHCId4BVTdc1BCwmCwSUBUULtPtRpTI5/sEmv2DBwntPqv953SaiDaghyMtcRkUR7Duh0SsrpCa
 wjYk3owK
 gQAdzxNakv6sPdiTr+dL3Qd9MJ0JT03BrS6Gq8cuSAK/112WGo9A/GisMvzlCevdCBPu0U+pL2t2AZOEGqDNzcOigl/0R5Td72oZzRpk485ZA6WxrPlRGzPWyK2f5suV1Sgb0dx9Y6A3+oNXLDq3xVf+DCajqokYEqykNSK/SyEemM1SmXlU+91q9D8hIhOS1yQIbC0Bu8BpSxp62U1uoqT9DXwi8yVxcSZbaYJt1/EP8twp8i2ieqwvl8ATlUTt8sXRbAhXpVa5Q5kHBurG3BPoZaU1SUwWLon+Vc2rDvSk1ceFv9ea/oKo3M+cuyOv3NTq63bcRhwfDlRjzAiNbogzTZ7P+KrzWIcG5w6MQRzwk+2irJZpt0s287zz8c1pBVhr/rJ/lsptdIwQH4b29rQcVPhPMs5zX9YTvDnpQz7x8AAOy0bQ7xJKci/9/xCSrQep3TPrVFqphXw/9t94tmHj0LNjLldI8D0uPwNEsYusa9l1Iutne2g3dJa5Wi2hB305c9ZYsY9O6oEWE8bNx7VeVaExZ93mx2he2r1RvjfkIN6IILswfrdvdsTT19o4UwHKONdhxgbfkdDJ0ulcZwvDLt5znbT8B8HPzbJfFj4xa2GkVnh+nGQTPL3CxN+AeP5Hr/Q8XWGzv5gYbK2H5nfzT8w==
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi Pratyush,

Pratyush Yadav writes:
>I have a internal bug assigned to me to fix this. It would be great if
>you could fix it for me. I'd owe you a beer ;-)

Deal :-) I'll send it separately from this series.

>Is it really that hard for your collector to sum up the areas. I don't
>mind this change since it is in debugfs and very simple, but I'm curious
>if you really need it.

No, summing them is easy. The point in v1 was that the collector wouldn't
need debugfs at all, and once the total is in debugfs next to bootmem_len,
all it saves is a loop. I'll drop this patch and its selftest from v2, and
we can come back to it once bootmem has settled down enough for sysfs.

Thanks!

Chris

