Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 5B59D606A31A
	for <linux-mm@archiver.kernel.org>; Thu, 10 Dec 2026 15:53:27 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=SkmzZMxI
Received: by kanga.kvack.org (Postfix)
	id 119116B08A5; Thu, 10 Dec 2026 10:53:26 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 0C9636B08A7; Thu, 10 Dec 2026 10:53:26 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id EFAE16B08A8; Thu, 10 Dec 2026 10:53:25 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0015.hostedemail.com [216.40.44.15])
	by kanga.kvack.org (Postfix) with ESMTP id CFFE46B08A5
	for <linux-mm@kvack.org>; Thu, 10 Dec 2026 10:53:25 -0500 (EST)
Received: from smtpin14.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay02.hostedemail.com (Postfix) with ESMTP id 584E512076F
	for <linux-mm@kvack.org>; Thu, 10 Dec 2026 15:53:25 +0000 (UTC)
X-FDA: 85528517970.14.A5371A3
Received: from mail-qt1-f171.google.com (mail-qt1-f171.google.com [209.85.160.171])
	by imf31.hostedemail.com (Postfix) with ESMTP id 5CC0F20007
	for <linux-mm@kvack.org>; Thu, 10 Dec 2026 15:53:23 +0000 (UTC)
Authentication-Results: imf31.hostedemail.com;
	dkim=pass header.d=google.com header.s=20260707 header.b=SkmzZMxI;
	dmarc=pass (policy=reject) header.from=google.com;
	spf=pass (imf31.hostedemail.com: domain of ackerleytng@google.com designates 209.85.160.171 as permitted sender) smtp.mailfrom=ackerleytng@google.com;
	arc=pass ("google.com:s=arc-20260327:i=1")
ARC-Seal: i=2; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=pass;
	t=1796918003;
	b=swm6maKBw5PSf6SOCLLxiJO7gkedLJAPER8H8l2YiDk8Fbi9pp4ev2XsqkJdXQP4l9nGA4
	kNxhGJrHu4viH08afYS/KDyFAVOAW1o5tuuSbHxAfHF6UMoUOZI3zmekH6G5GWs0z+5L9S
	Lzwj1HpstPWFZHvZUUzAmrOnEMBOt10=
ARC-Message-Signature: i=2; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796918003;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=YErFJXmIu2B6zitlTu5fyPPaktBmaTvo4RdzandZlos=;
	b=2uZEw7pUpCg1vycofNqV2bStJY4zD+DA5QuqR0YSP5K6lxpc++9lUUN+2cW3BkGmlfipDp
	9OpQ+QFiFs4j+bz2kI6AXOtIJW79e75xR1eLe8JrZzIl5RlH+pPV6A290OK3BGCPzQtGdj
	BjQPzt+p4ShREgjsJy2u2H11LbDHWAw=
ARC-Authentication-Results: i=2;
	imf31.hostedemail.com;
	dkim=pass header.d=google.com header.s=20260707 header.b=SkmzZMxI;
	dmarc=pass (policy=reject) header.from=google.com;
	spf=pass (imf31.hostedemail.com: domain of ackerleytng@google.com designates 209.85.160.171 as permitted sender) smtp.mailfrom=ackerleytng@google.com;
	arc=pass ("google.com:s=arc-20260327:i=1")
Received: by mail-qt1-f171.google.com with SMTP id d75a77b69052e-55e31e33b00so22247361cf.1
        for <linux-mm@kvack.org>; Thu, 10 Dec 2026 07:53:23 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796918002; cv=none;
        d=google.com; s=arc-20260327;
        b=Hz7NcXI8TIEXB7IkYbmQT6BQAkcqtjCA13TxXPcATf6VpENUbm/ltOFXvngUYovfhI
         +sJLwcORpwSjVpb9NhelstVpyFellBVuvzCfzOej/VUEQcb12dvYvVj8/VelpG7Nv+0o
         FyimmGHRY7G6MbqPASeVKH7D8fj0Fwrd4L2ieDGIAONZt3wabphEaVoNQXbdcgTl/PQy
         0hOy44acQ8f+17/GT1y0aDeiCLA/E1ZW83mbLwrKVWBRg5HhQN2uRDg8orcnQCsQlB3M
         2PrVk4/7FtF45h0LHvmAqYrckdK9bBTXkreGjPBsBjLKMBM+JDVQ0AstgIYUB+Wjao7I
         oO8Q==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:mime-version:references:in-reply-to
         :from:dkim-signature;
        bh=YErFJXmIu2B6zitlTu5fyPPaktBmaTvo4RdzandZlos=;
        fh=mcbB7Y6qJMDV+b+yMkMoFQ8kW7JhDI/atIX87VgcNKI=;
        b=fN48gBI4bN/Y51+9XzItWfXP2NcQO5om0yIwcPmidjruDP5dtDVpCdiado3PaIKyJf
         BM7RKnMAH4xDbdktH+GYjt17YfYFEPyJLdkMacpoRnrJYlilO94U6k4babbfAMegnjYv
         J2o48yMJ7hAsSC6kxFSn250Kg+EU4EHLgyeA33tIgI+C0mKsDHcUcdArp30bHA54jKq7
         evU033ZJH97oEgacdDb4XcGYQi1MvqIUvNH2FfUhBlL+lZrxz/i8kgQ96YKWONKHosRz
         VfzcqEXHvsKOellGmbTGtALV49TMR2xDMXcAN1Jj9/PqBH44KAm0VEMRlGjLV/ISVht4
         yv/A==;
        darn=kvack.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1796918002; x=1797522802; darn=kvack.org;
        h=content-type:cc:to:subject:message-id:date:mime-version:references
         :in-reply-to:from:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=YErFJXmIu2B6zitlTu5fyPPaktBmaTvo4RdzandZlos=;
        b=SkmzZMxIt9wKxAu5fe46u+j401ZqBhIU5XEVc289CuWRDfEVYd18bqNs9umT50uSgp
         I907TLwLukdjgxuWA8ExW4JtCY3ofJzHdc7AlOoLoKiPtiuaT+TfTkGsQxvf0U2dQHsV
         YHplQyISlbupHqtKUIyi0/NHlyJSknxt6b7Eet4ozMbk/XBedMAXpJlxpe/w7RAJxR1z
         GX85/5JGFEWT29oI4Sw4RqEEas32rqkPHOGuOPkV/x0fO/eBHzr1LUoW378YAriL1b4s
         QQzfqgVTOx7jfScLAANZ6rPh+91kt+OBhbQjkOcxayBVFpgK27wuXy6wtvSAhSrBsK+t
         b6/Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796918002; x=1797522802;
        h=content-type:cc:to:subject:message-id:date:mime-version:references
         :in-reply-to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=YErFJXmIu2B6zitlTu5fyPPaktBmaTvo4RdzandZlos=;
        b=ND6Kt864dzhme554P3HYwOToQC13/XlfCwxIqrA5217jXnBtZMlk/TViCEbQyiXId5
         VF9UR4ZMljH7Zz/Ipj45S8d3SunixrtuDS7JVywsGw9Sksjhw7ANuhSlv00YiTTPQTGW
         AWKWXDSxeE+32kuNREFG3DBJdG9RotQXSJz15W8vuazxbFjko6M3OLILLJ/rX1sJGphV
         r5z6wtA5MfTEl4+kFXm1tL8HI+1/Xl6h1UaioadYsOpTY536qESNUHcKxsp934ajsNJl
         Ht27ACCeevkFC6S0tpxhXtxFJZ7kFwL8GUmzY2YlKJ9O6KeeUK2u7n12oVy3zB43M2sU
         9mww==
X-Forwarded-Encrypted: i=1; AL+hErG9dA23J+Ri7sVg8j8l/0rtlS/Z6lWR/BATwrPEv/06lK47NjG3qy06RBwZTiKukXVLBVF/yVpGWA==@kvack.org
X-Gm-Message-State: AB4q+uFXsKLdQI7zlIW2v/F9TG+qj5T+sDOHvBFWsMbI0LFntcuIgU2R
	n4MnJYT4hH/qXsEWt2SbVKotAxAh5lr23tgmPa01/ErgIJ6d80MizU5YXnQJ89Emc2w5ac/k0yZ
	g7bB5WEX//ZgbavekAQ4EfDug8zJA76a8NiLyYvJo
X-Gm-Gg: AZFdTZcdeXu2+e/DlyfnqyNSlyPLuH0aC/jQKNHFQieIbJHXx0EkIEe7Fj45UfeyaAU
	F/+t8/uqWGkDlZx5lmcRGjo7eWFjaatEBKq/xiINqqLm7nTcUFsqmnxR900WzkKeLifMgT+4a+T
	fbfNLIFJPopgNWm5WcNvv7lMJgSO7GOukQeESE/wKKy1e+51SKdYay5BL/Fllt4nwvmaBTUMl0J
	NfgWB5zDKL/QATcVIbYLd8x04ugmzmcn0+MhFBJWLTSBAcx/tOhwQoMh6nOgy3uWCNXZLWCEtsI
	Dox/sgPtcIl59daWlKlINM8bIYVrg6e7aaFMLgs5QID4sAkGvjWoicarDXcENSWe0GglW7OGj1C
	D97Tn3kX+EHB7X8kmuT6r5FjP5plFY5EuHr7hAxghtECZgzOpNXsw84eBTI7LPzv8P9Gfm5dr1V
	qpCT9Xsufl9/H9YOIIzToM6MQdvf6aCZF6
X-Received: by 2002:a05:6214:529b:b0:921:6ddf:1019 with SMTP id
 6a1803df08f44-923c36dcfe8mr96722546d6.49.1796918001660; Thu, 10 Dec 2026
 07:53:21 -0800 (PST)
Received: from 176938342045 named unknown by gmailapi.google.com with
 HTTPREST; Thu, 10 Dec 2026 07:53:20 -0800
From: Ackerley Tng <ackerleytng@google.com>
In-Reply-To: <axqapSNoyubyvs9J@qcom.na.qualcomm.com>
References: <CAEvNRgHb0iGkL+AYEfmdSc6BmUND0M0DTwUjNPxQFnu07SWZEg@mail.gmail.com>
 <axqapSNoyubyvs9J@qcom.na.qualcomm.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Thu, 10 Dec 2026 07:53:20 -0800
X-Gm-Features: Aa3M54o5nLdH9YxzfWHw9PezT9C41_PaoqpZYQ83jWJ-V-JK10A_vDPztB75o8w
Message-ID: <CAEvNRgHb7SNOHGA4SONGma6P0ib2WL2ak6A6CW6rJkAfkGGhww@mail.gmail.com>
Subject: Re: [Invitation] bi-weekly guest_memfd upstream call on 2026-12-10
 (2h earlier!)
To: Karim Manaouil <karim.manaouil@oss.qualcomm.com>
Cc: linux-coco@lists.linux.dev, linux-mm@kvack.org, kvm@vger.kernel.org, 
	pavan.kondeti@oss.qualcomm.com
Content-Type: text/plain; charset="UTF-8"
X-Rspamd-Server: rspam02
X-Rspam-User:
X-Spam-Status: No, score=-13.7 required=3.0 tests=BAYES_00,DKIMWL_WL_MED,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,USER_IN_DEF_DKIM_WL
	autolearn=no autolearn_force=no version=4.0.1
X-Stat-Signature: 6cpat9z898ad5k4okssasmonetmudh8x
X-Rspamd-Queue-Id: 5CC0F20007
X-HE-Tag: 1796918003-682384
X-HE-Meta: U2FsdGVkX19uSpucge1GTJa8fAp/D07hky2EAcRf+tN79Zl4LIAAvcB77QugNMh/2PjYFaLZzVMNrPV9nv1gvGjhXzSu76N2Ugce7rmLYBQGUgyiBNZwg2dyrDAzkXOgp4KbxWpMRYaDn+YBQ0EUkQDdAUyA4ESJ3eOpzQLbixZMQsgQj7SrWwlP1muGT60dJgEndqSAjdoQ/yS6vRr4Q7frfx8bei6+Ica1JI32xrLIlS0yhxO0aM5VLXcLlC9wajJMDzLMLbSIptcZBKr8V3mYCo4R1V3JcO2zUWQK3+t748HbS3WDnkdVgu0pMvxxJ9weqPkjHawErDMJBchIvq6Ue7mLJhb5JAz34n6ohTUKx34wPkz9PvnvIrpgY84VDu7IeLZCqLUWtWFcNZ7xgxGBHibrjZMjQqh9Re8l8/XloBJOnf+G98TW3eDszi0L9+rXY02pUukNUnnpGASmoxFZ1aDSvVsIRUKBX53c73rNlEmv1ywogIVGZbYrsggNSfYLakbt65fixPGoeRi1ELeq7ZrDmCYSnJZwHlNJ+WG3cCAa++xkfIZLJhDStiyez3RR8HA0eDwvdPfPOlVktguSpt8optlDcNdHcn/7OgHQ2z1wuxx+YXWcQc4hMKWwDAlO5UOerWYSbDh4aV8E/8zcJx58rNe5ACMwN2h5whOxKWLeyH5ueG9u3LZ0PAwD1cnyHyRrr4yJDK1Dl83748TaLd9WYlaYJ/e1YJHoJX2D0stYmKPOHo8j+BANcLJsZ2Qeo7/XQ4EH4QTA2uoAOttibpyR3z461vRBwtKhvap36UvrqG4DjKC8sJTtlMndZ1UZnuBRMuTloUkmcEXh5pXYtT0CsXdFXOpG/bLyXYpwfBxT7Gv0exDiWq2xDWWoMjSTxApTG7AcWeWYl57hpTuY1783hEnA+7OhR12H6D3kYfOfWJtVVYbnDSEFqGIo29OAQE38ggfJyvSjqOv
 ri9YNqu/
 1MwOYjufIlmo4vG+/rf7fg9KJ3hbD1+81pBqIV2ToBzJyk+ahBFutPMGSdckVDUP/D84WSlrrVxpYBWzhVyX8EQHTDK4dcqmnTR5bPrqMA7zN+mK0Iq6sBld69Ea7qHh+esdFqOadXyo7JLf6bs6DLPbHkzFLMBt22a43iuN2ajwtDPvQ9UZSq12SZx7br7CL7IQH39eN0lFQlIiUxx2ftoEkvqz8tDgWYNrkc9vE5EHg6BR5yZLq/T639S/TBE4139+8Kz5RGnwo6bIut/dnRQ7GL77ZO5pXD59Y7cXCwhnj7AOlEpBrN8AIGRXcGFv3f9mE8Qu7aazMX7Q19VvX/m1ADxC+3SI6Vr5+LgRr4cY2C60+ckSissFUadrXC3QoHg00TV1TdrvSolyUa7lKAP8PmnqnpwYsqZAUtmQh16fPntB8gtSsNZ9KTvCdJZofaSRBzwmP+XKNGiChLKGieuNitscZjsKm2PIkgSw0YIFFcGNh9cKmRsHyKIIzSi12Jix96oRUzMssvZuOJSISDuZcpvz0CnQzEfsy5G/WHbnfUYlvx7XDFlS4+OfqliB6c1Jd2Uwld4LLtWsFtiNYVPHHTnHm1RTxEhwCbhw8IZpiRfV0jEKqcbzoCEm7bIHm7B1mXx0A2euZp2XMC4UH3y0xgw/Q0eDvJFE3G6hjAhau28Dhi1OEkVQM/b64TlJpeVfcAx5wh9Lel/8vDqXAxUDYdKgNpoEzOEoomOCnMwzyIbBvI90fi1dgza9f1mN/wNcBw/PxnrqFqWvqT6EZooeenr3m9xST5fpMLax93qALMjg=
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Karim Manaouil <karim.manaouil@oss.qualcomm.com> writes:

> On Wed, Dec 09, 2026 at 07:02:15AM -0800, Ackerley Tng wrote:
>> Hi,
>>
>> Our next guest_memfd upstream call is scheduled for tomorrow, Thursday,
>> 2026-12-10.
>>
>> Please note that tomorrow's call will be *2 hours earlier* than the
>> usual slot:
>>
>>  - 6:00 - 7:00 AM PST (Portland, GMT-08:00)
>>  - 3:00 - 4:00 PM CET (Munich, GMT+01:00)
>>  - 10:00 - 11:00 PM CST (China, GMT+08:00)
>>
>> On our agenda:
>>
>>  - Plan for TDX huge pages (Yan Zhao from Intel)
>>
>> We'll be using the following Google Meet:
>> https://meet.google.com/wxp-wtju-jzw
>>
>> The meeting notes can be found at [1], where we also link recordings and
>> collect current guest_memfd upstream proposals. If you want a Google
>> calendar invitation that also covers all future meetings, just write me
>> or David a mail.
>>
>> To put something to discuss onto the agenda, reply to this mail or add
>> them to the "Topics/questions for next meeting(s)" section in the
>> meeting notes as a comment.
>
> Hello Ackerley,
>
> We are interested in resuming the Gunyah upstreaming efforts [1,2,3,4].
> In particular, how can Gunyah become a consumer of guest_memfd. Me and
> potentially Pavan (CC'd) will be in the meeting today to discuss the way
> forward.
>

Great to know that there's more interest in guest_memfd! Here's the
alternative providers RFC [5]. Lots of ideas popped up for me though
none really concrete. :)

guest_memfd assumes responsibility for keeping memory around for the
stage 2 page tables, via KVM (and perhaps the IOMMU page tables, via
iommufd, if things work out the way I'm thinking it would after
alternative providers), and now maybe also stage 2 page tables, via
Gunyah?

With that responsibility it's almost like guest_memfd's inode refcount
is the refcount for all of memory managed by gmem now, and everyone
using gmem memory needs to inform gmem for gmem to coordinate that
usage.

With this lifetime responsibility, gmem uses the KVM MMU invalidation
protocol and is quite tightly bound with KVM there.

Also, now every guest_memfd is bound to a single KVM from creation
time. That is also a point of friction when we want to hand gmem memory
over to another struct KVM. [6] describes the use cases and the design
for that. For now, guest_memfd not only tracks that memory's
shared/private state, it also tracks that the memory BELONGS to that 1
VM. If Gunyah is going to use gmem too, would Gunyah want this same
per-Gunyah VM memory?

Does Gunyah only want the part(s) of gmem that blocks private memory
from being mapped in the host/IOMMU (WIP)/direct map (WIP)?

Maybe the core of gmem is perhaps not about "guest"-ness but the private
memory gatekeeping? I was also wondering if there are other kernel
usages for not memory, but a reference to memory (alternative/any
providers) that userspace has a handle on (fd) no access to.

Question for the KVM side: somewhere on the guest_memfd wishlist we
wanted to be able to have special, virtualization-specific mapping
handling. As an example, if the last page of a 1G page had a hardware
memory failure, we want to split the 1G mapping in stage 2 and only zap
the last page so that the guest using the first (1G - 1) page would keep
running fine. How much of this wishlist should be shared with Gunyah vs
kept KVM specific?

> [1] https://lore.kernel.org/all/20240222-gunyah-v17-0-1e9da6763d38@quicinc.com/
> [2] https://lore.kernel.org/all/20240829-guest-memfd-lib-v2-0-b9afc1ff3656@quicinc.com/
> [3] https://lore.kernel.org/all/20240618-exclusive-gup-v1-0-30472a19c5d1@quicinc.com/
> [4] https://lore.kernel.org/all/20250424141341.841734-1-karim.manaouil@linaro.org/

[5] https://lore.kernel.org/all/20261106-gmem-alternative-providers-v3-61-8484dde66a7e@google.com/t/
[6] https://lore.kernel.org/all/20261026064424.3003536-1-gongtao@google.com/

>
> Thanks
> Karim

