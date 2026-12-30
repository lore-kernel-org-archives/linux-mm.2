Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 43E25606A68D
	for <linux-mm@archiver.kernel.org>; Wed, 30 Dec 2026 09:17:08 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=feJcU1Z7
Received: by kanga.kvack.org (Postfix)
	id 4C4E86B05B5; Wed, 30 Dec 2026 04:17:07 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 49C986B05B6; Wed, 30 Dec 2026 04:17:07 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 3B2836B05B7; Wed, 30 Dec 2026 04:17:07 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0017.hostedemail.com [216.40.44.17])
	by kanga.kvack.org (Postfix) with ESMTP id B1DDA6B05B5
	for <linux-mm@kvack.org>; Wed, 30 Dec 2026 04:17:06 -0500 (EST)
Received: from smtpin07.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay01.hostedemail.com (Postfix) with ESMTP id 1F3DE1C45DD
	for <linux-mm@kvack.org>; Wed, 30 Dec 2026 09:17:06 +0000 (UTC)
X-FDA: 85600095252.07.2C5BC41
Received: from us-smtp-delivery-124.mimecast.com (us-smtp-delivery-124.mimecast.com [170.10.129.124])
	by imf21.hostedemail.com (Postfix) with ESMTP id 836991C000D
	for <linux-mm@kvack.org>; Wed, 30 Dec 2026 09:17:03 +0000 (UTC)
Authentication-Results: imf21.hostedemail.com;
	dkim=pass header.d=redhat.com header.s=mimecast20190719 header.b=feJcU1Z7;
	dmarc=pass (policy=quarantine) header.from=redhat.com;
	spf=pass (imf21.hostedemail.com: domain of mpilaniy@redhat.com designates 170.10.129.124 as permitted sender) smtp.mailfrom=mpilaniy@redhat.com
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1798622224;
	b=xltbusUSTMoOmFhIQmBZt/V6m2Om9YXQb5EclqA6CIVvD5L3pFtCQ5wmg35PpS+ebW0oxi
	D/sXbKFTeIx9taqxe3AmiOhiDIHnsyxGeO1mSvFFxUIXxdmst3xUSHLkV3SRdOWT2RDWfM
	wlN94AdFTl6A+r/kNie94jjPa0pvalI=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1798622224;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=rVXsmZJOthDRXqQ3lbFRUcMvksdA+ujfdn3tjyXvKTc=;
	b=Ao0t+ryaQNSSXzSc6qaWYVDgBjr7uuMYnBBiKk8gTS/5FBYm1A6SkSxsZPTgPbBHsqweNz
	zg1tzjYP2dbfXKcG+YVZBa7V/SKUxV6rMI6PusYj2NFmih3yr/YRLIRqG+NhnwbwZ4CwSw
	EqAK57YWeRoe9LAiL9WFyT9JAt8N3MM=
ARC-Authentication-Results: i=1;
	imf21.hostedemail.com;
	dkim=pass header.d=redhat.com header.s=mimecast20190719 header.b=feJcU1Z7;
	dmarc=pass (policy=quarantine) header.from=redhat.com;
	spf=pass (imf21.hostedemail.com: domain of mpilaniy@redhat.com designates 170.10.129.124 as permitted sender) smtp.mailfrom=mpilaniy@redhat.com
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
	s=mimecast20190719; t=1798622222;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=rVXsmZJOthDRXqQ3lbFRUcMvksdA+ujfdn3tjyXvKTc=;
	b=feJcU1Z7CMijh2kNAuPbV3TWsG2f56bEB2qBs1eiRXi28+u/BjQyzw41upCL48ZvDm2V54
	KT6e02i0BezzOIxxexcal9dtuKmshErSYPBg6qJZGdOB2xPIzNH+cGjfbqWdutQmwWcH5D
	ngVfF+3mOFQHlbtnW1DQA18YCHK5178=
Received: from mail-pf1-f197.google.com (mail-pf1-f197.google.com
 [209.85.210.197]) by relay.mimecast.com with ESMTP with STARTTLS
 (version=TLSv1.3, cipher=TLS_AES_256_GCM_SHA384) id
 us-mta-1-e2pPtQLPMRGX1uV4H2dFDQ-1; Wed, 30 Dec 2026 09:17:00 +0000
X-MC-Unique: e2pPtQLPMRGX1uV4H2dFDQ-1
X-Mimecast-MFC-AGG-ID: e2pPtQLPMRGX1uV4H2dFDQ_1798622220
Received: by mail-pf1-f197.google.com with SMTP id d2e1a72fcca58-8e0a705db8dso7531522b3a.3
        for <linux-mm@kvack.org>; Wed, 30 Dec 2026 01:17:00 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798622220; x=1799227020;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=rVXsmZJOthDRXqQ3lbFRUcMvksdA+ujfdn3tjyXvKTc=;
        b=lOAv2T+5SAURP4ZMY7y4SEogHv/WOj5n9P41aObonl+EXlXnaGBoiGrE4jlWUfRUfp
         pvCQ7BGv/+q+nqTMOp9btskUWWlxKogtkauTWOf/cmYFIDFBMCbCS4QKgV+ef7EsiW4t
         xtWPWtdCv2FR1ZRb51DRiAtX1sPnVqj7ieSpsFN7EB44o5aIzk+YO6NH0PUEDYDr4rgU
         hLOWxGzPtELiwzL4zMsCx6DtctuqTz9hif+nBKUPvTQp4bq+LefykjNg3kb4G4oXaXgC
         dQ2B/5Ei44t3FcvY9ZeBbbf4yQLQWpM1IBdMxtYA3knmJ7Si6mFcRaPvYr91WmzzNUYd
         U+JA==
X-Forwarded-Encrypted: i=1; AL+hErHLRr70Gpt+FmzZ1bfT2PAlykXOWu5ISiVKAXMTJDvZFMCe9HkBW3RzeotnstRVxVkw0r3SeJS/1g==@kvack.org
X-Gm-Message-State: AB4q+uFOyUG9RX/ZV0TAgpGs6BbzU+kqn03L9Y3WVftHudrqexjXIXLT
	9Kx70cGJ4LgfvuwRs8OzYGNzvIM6L4gc/J328QgGQTRf7b2lDuh2Q1jSUtGHmDWjp7/BzaC3VZi
	D6ImxSCKmzKxhWF6XbEYbcTxsq4QMcR9rn9S88ozgwWMjh9CnYtm+
X-Gm-Gg: AZFdTZexOQtonaBK2W07zQr3WqfBiddqFbZhpo5od/m7n6DPF4WqH36f4E4ATfEvPEq
	eBRUUVVhOAG/a2wIiuRX2U28VMf2Vs17fQtSUnKH7NIq94LH2KGNhYxFSutbf9gTe53DDcZfk70
	dJo+dsWwYSRTZYMjGW2zC7JOU8OT3d1SdqXbFE4daGKwBhsevSLPJQYyVnaGeOY39gE610o2BFo
	44B/AJnRws9fWwARug4kIk4bPuT6Us92JEQuSjsyIvMXN8jbNae0hGZvKc8Qf5Pn3takB6ncrBP
	D7baDgX166/nRDG5tWccIGLUGtZkbsJJYPFC33EV2Uah1Wy3u/v3uOPmayJcSTlPLuyCNhNLQHr
	1ldUO7AhH14rDO+5VrmCKMuYSAfpGohhusTzQrnhDbepokLnLE8/efwpim3sgJ5LUDgLue1qBKC
	yTVme9ul6+Ael2gcN08Wbyn8jz+s5gVlMXdryk/s9+oCQ1idHFcgYMlyY=
X-Received: by 2002:a05:6a00:4c12:b0:8dd:856:c8a5 with SMTP id d2e1a72fcca58-8f274dadf1emr17352698b3a.47.1798622219739;
        Wed, 30 Dec 2026 01:16:59 -0800 (PST)
X-Received: by 2002:a05:6a00:4c12:b0:8dd:856:c8a5 with SMTP id d2e1a72fcca58-8f274dadf1emr17352674b3a.47.1798622219306;
        Wed, 30 Dec 2026 01:16:59 -0800 (PST)
Received: from ?IPV6:2401:4900:1cc5:c01a:49d5:9548:e34f:8f57? ([2401:4900:1cc5:c01a:49d5:9548:e34f:8f57])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8f24626d04dsm24893122b3a.37.2026.12.30.01.16.50
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Wed, 30 Dec 2026 01:16:58 -0800 (PST)
Message-ID: <95ac1b67-5ee0-4475-8148-abff90c3b957@redhat.com>
Date: Wed, 30 Dec 2026 14:46:49 +0530
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v4 1/8] kho: reclaim the metadata page left reserved after
 kexec
To: Chris Down <chris@chrisdown.name>, Pasha Tatashin <tatashin@kernel.org>,
 Mike Rapoport <rppt@kernel.org>, Pratyush Yadav <pratyush@kernel.org>
Cc: Alexander Graf <graf@amazon.com>, Baoquan He <baoquan.he@linux.dev>,
 Rob Herring <robh@kernel.org>, Saravana Kannan <saravanak@kernel.org>,
 Thomas Gleixner <tglx@kernel.org>, Ingo Molnar <mingo@redhat.com>,
 Borislav Petkov <bp@alien8.de>, Dave Hansen <dave.hansen@linux.intel.com>,
 "H. Peter Anvin" <hpa@zytor.com>, Jonathan Corbet <corbet@lwn.net>,
 Shuah Khan <skhan@linuxfoundation.org>, x86@kernel.org,
 liveupdate@lists.linux.dev, linux-mm@kvack.org,
 linux-kernel@vger.kernel.org, devicetree@vger.kernel.org,
 linux-doc@vger.kernel.org, linux-kselftest@vger.kernel.org,
 kernel-team@meta.com, Breno Leitao <leitao@debian.org>,
 sashiko-bot@kernel.org
References: <cover.1798561164.git.chris@chrisdown.name>
 <39349d86eec8884abdb57b536e71d4156ec73f30.1798561164.git.chris@chrisdown.name>
From: Mukesh Pilaniya <mpilaniy@redhat.com>
In-Reply-To: <39349d86eec8884abdb57b536e71d4156ec73f30.1798561164.git.chris@chrisdown.name>
X-Mimecast-Spam-Score: 0
X-Mimecast-MFC-PROC-ID: QIW47UR9QxKQ2aLQAcHNpXRK4Qn-oGhlXDwYe33xJYk_1798622220
X-Mimecast-Originator: redhat.com
Content-Language: en-US
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Rspamd-Server: rspam04
X-Rspam-User:
X-Rspamd-Queue-Id: 836991C000D
X-Stat-Signature: fmot3ru5pp188np3n1jpaf94qytaiar9
X-Spam-Status: No, score=-18.4 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_SANE_1 autolearn=ham autolearn_force=no
	version=4.0.1
X-HE-Tag: 1798622223-528619
X-HE-Meta: U2FsdGVkX18htUA02Eeg1SFvf7ypmu9Pg8g0PaGj6G1hnRAYWo9WNih9s8ptp81wbkucKTDQj7gbVPUT7J14Cx2xAMYobMEG8oR95ri9tq757IBGyiuTfbvo8SfA++wcYfRiJkyNiMDgXDYFpHeRym0po0WP2LhmF16Ym8qQBk2LRE9/noF1hwP4Wy6cTXcDPreQygALUutXIbX6zSl3QRN6nz2xrMNb9efDjTohj+nwwavff4nOcTYfqX8YwcDACj0pGwnj1BT/gvywWahcmugow3Extk/tJIYW2TDtq4olV4OAHL+a0X1NG56N9GgMJ1Z6NdDW/fMlImKby2ZAsjBbB7QpQEXmMrw2G4SqZ320953B6yzCCW/ROOg7qo2xSVP7MquxZwvdsPN3t/2CRPIne3otUNdCd37cIdJe0NStAlQLpmSZgYr9IMNOkMurXMEaBQCVuMtpenK+MQoawSqj7JVdE1wSYE+YgwnJLc3QFc29bHjsZgmz3Jm0HLxWu+E658W1BQI+osvGwdK8TXtAGDENrm3fUiHQDn6/yRDkiudZ41yPGr6vPrH2oqzUq9HDcBVIGVKWBbpB9Ezg1n0KJSpGFJVhjLQncfcxWTKJZAv9MCYzN3XWPYWE333dXUUmrCGTI0qeopP1VNKVg7QPUeknFtCi9aFDzLi55v8B3MoDS6zzy35hiYk/px/x3vETCVcJMuDnJxIfgy3TAt0mEiJ/s51y5p8Kic4jC08CV0gnOnj3fx5EqDyy6FnuxOfNDhbkjUkyw4RIgVPXlyg2wOR6tX+Sj23DreM03s/EvNFF9VWT+FTCQyuPqnM4umEZXH5QlQw/AWr6GC8HWT7coWosHOdXu5aYXhdwKjipzom/wEXa66SqgKARlfX7Hbtw/TjQmd8Pdxnh8ZJl6mxeJCCN8cGO3fGTBTQlF+xHazxwPxdNlwK4il814SBUGNjQu3Lq0ia7Dffw9UA
 y5igOuPQ
 Mz0GfQ9zEQOOA4IW/7km+ZG0/V1HlDzIiWHoeYcp7/s7krqmfDGtl+vCuk4mQ8ETrX3UPsW+n7u5j7rOp4xWHuFa3oKX3cbZHiS+pVMa2VmrCQqeVX2ihw6TSTEas0HxA7yDPOa/oC8KAqzOKHusYvCr4QuoELOu87NOYlNLFOnxlEzt2snrGQnSCJY/cYz1owGeHMv6WZ7NyN/LHlKm3ZMiH79O9/nSfaCNELaMo58ZIO+JHwXE3SZLpDeAvZz388198WOSi37Yr2yy1dWeAvB6oaXhnDZ/YJzqH48vgIpJ/owhpiLxezjDGeBX64diHraqbNlortvR5RAJddmvqWPo1DaMkzEo3pZKhf0vjJMkRayi/eF5Y2WozQajz3hi3vGrRbAZ6/Z1dnUQF8U+j9BpoJ/qeoEvXRW+IyznqIw+M4M4jDUfoBTjK8GPcCsLmzLrkJ94J4UzDV63lw04vRvaxwoW7z4FdBJ1k5ko4pFUhQWWYf1rJpGI59rovwR8MFVV5doAuEiXxoxtlKX+Xs4jfcvdm3Rj/iLfpfZcEdNTQ+KLiwdEAX368NmO+g/7pYb+BSDFtatPsFljfJkZMPDv6A66T9Z++bfXasGO25utketjf9sTJzhGarpksypdApMw8Zq1hGxzJXIo=
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1



On 29/12/26 9:50 pm, Chris Down wrote:
> After a KHO kexec, the new kernel keeps the page holding the previous
> kernel's kexec metadata reserved for as long as it runs. It only needs
> the page once, since kho_in_kexec_metadata() copies the previous release
> and the kexec count out of it at boot, and nothing reads it again.
> 
> Free it with kho_restore_free() once copying is complete.
> 
> Tested-by: Breno Leitao <leitao@debian.org>
> Reviewed-by: Pasha Tatashin <tatashin@kernel.org>
> Reviewed-by: Pratyush Yadav (Google) <pratyush@kernel.org>
> Signed-off-by: Chris Down <chris@chrisdown.name>
Reviewed-by: Mukesh Pilaniya <mpilaniy@redhat.com>

> ---
>  kernel/liveupdate/kho_core.c | 2 ++
>  1 file changed, 2 insertions(+)
> 
> diff --git a/kernel/liveupdate/kho_core.c b/kernel/liveupdate/kho_core.c
> index 055e0fa3e604..22e4d11052cc 100644
> --- a/kernel/liveupdate/kho_core.c
> +++ b/kernel/liveupdate/kho_core.c
> @@ -1826,6 +1826,8 @@ static void __init kho_in_kexec_metadata(void)
>  
>  	pr_info("exec from: %s (count %u)\n",
>  		kho_in.previous_release, kho_in.kexec_count);
> +
> +	kho_restore_free(metadata);
>  }
>  
>  /*

-- 
Regards,
Mukesh Pilaniya


