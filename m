Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 110E0606A335
	for <linux-mm@archiver.kernel.org>; Wed, 30 Dec 2026 09:14:01 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=L7eS/ve8
Received: by kanga.kvack.org (Postfix)
	id 818B16B05B3; Wed, 30 Dec 2026 04:13:59 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 7C9226B05B4; Wed, 30 Dec 2026 04:13:59 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 691766B05B5; Wed, 30 Dec 2026 04:13:59 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0016.hostedemail.com [216.40.44.16])
	by kanga.kvack.org (Postfix) with ESMTP id E8A316B05B3
	for <linux-mm@kvack.org>; Wed, 30 Dec 2026 04:13:58 -0500 (EST)
Received: from smtpin21.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay06.hostedemail.com (Postfix) with ESMTP id 6CFF0A895E
	for <linux-mm@kvack.org>; Wed, 30 Dec 2026 09:13:58 +0000 (UTC)
X-FDA: 85600087356.21.1337C41
Received: from us-smtp-delivery-124.mimecast.com (us-smtp-delivery-124.mimecast.com [170.10.133.124])
	by imf05.hostedemail.com (Postfix) with ESMTP id 00D53100009
	for <linux-mm@kvack.org>; Wed, 30 Dec 2026 09:13:55 +0000 (UTC)
Authentication-Results: imf05.hostedemail.com;
	dkim=pass header.d=redhat.com header.s=mimecast20190719 header.b="L7eS/ve8";
	spf=pass (imf05.hostedemail.com: domain of mpilaniy@redhat.com designates 170.10.133.124 as permitted sender) smtp.mailfrom=mpilaniy@redhat.com;
	dmarc=pass (policy=quarantine) header.from=redhat.com
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1798622036;
	b=Y7v/tNiSvJ4wxqLk8gUIRqAZigObm8ropRPax21xt7ncclC1SqkYZEsJXbjev7CF7e9k6F
	B2tH6H/YWIv44XWb/COgOsfjSN4T8JMsbmjSpMZqzmAvUtDD+cClujCpznRmj7njl5JZIV
	y/PMqtyPWTQZUtByfnq5jmcS+po6TBQ=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1798622036;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=GNUgXSxoh9vhwcW8P83HDgHqUuIxxm7fZztmvPZQqAo=;
	b=l6QASo/rh6v/1AW1gEq0hGK88P3PaPd3O59cghgtAu2wDLswy7hptw8YgTxtsw8vFZErmO
	qiOwLYWLlA1DdovZFHI3NU0ncTCtioLsI/2GprppKazJeTYKjKFTaI7UHu84dzV6+rRKDj
	f4Lsz6rHAwLHzVwT9NWLTrXf05sqshE=
ARC-Authentication-Results: i=1;
	imf05.hostedemail.com;
	dkim=pass header.d=redhat.com header.s=mimecast20190719 header.b="L7eS/ve8";
	spf=pass (imf05.hostedemail.com: domain of mpilaniy@redhat.com designates 170.10.133.124 as permitted sender) smtp.mailfrom=mpilaniy@redhat.com;
	dmarc=pass (policy=quarantine) header.from=redhat.com
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
	s=mimecast20190719; t=1798622035;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=GNUgXSxoh9vhwcW8P83HDgHqUuIxxm7fZztmvPZQqAo=;
	b=L7eS/ve8dcYWiRD7WSlnNpYSQ3gGEN7GusHj+cTYMugm//fJm7ZxTwqSFxVavy7t2U7KTK
	0oOoIbcbCffGOCjlrELAvpPpqJgZhv1Bm6s0J7uss3emjap1/6rv/kDFJ001PTeG/D05eP
	ZBDlbo/dtLrjSw07UswfZKYj2MTpYCE=
Received: from mail-pf1-f198.google.com (mail-pf1-f198.google.com
 [209.85.210.198]) by relay.mimecast.com with ESMTP with STARTTLS
 (version=TLSv1.3, cipher=TLS_AES_256_GCM_SHA384) id
 us-mta-692-j67A9b9wOtaruNdrplU_pw-1; Wed, 30 Dec 2026 09:13:53 +0000
X-MC-Unique: j67A9b9wOtaruNdrplU_pw-1
X-Mimecast-MFC-AGG-ID: j67A9b9wOtaruNdrplU_pw_1798622033
Received: by mail-pf1-f198.google.com with SMTP id d2e1a72fcca58-8f2b36c3cfaso2679579b3a.3
        for <linux-mm@kvack.org>; Wed, 30 Dec 2026 01:13:53 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798622033; x=1799226833;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=GNUgXSxoh9vhwcW8P83HDgHqUuIxxm7fZztmvPZQqAo=;
        b=Gfu/ioQzyt6OMVDKBQHZz1le0ya/1G1GgJRqIbBUbeQE6raE3yIszW1QKVKJWDsc04
         lwPh3o/wUSiqM3bagcTOu4Fp5WQLtp4W1UKJt3ag/IvMwghPP+6yQ10zJMJIXTKXbABC
         pZtlHWmFj4X8ENzfNysT02wpq1j8t/RQpHEPBhYVKz2Dtb5zPL0nU9MQNBnDI4yrVt3w
         8wHgk/yxLmKvkQynyCsNismfh1fQ1Q8ah6WQsNu8K5Fy+jmKV2JqnLM0jahAFX4mAw6V
         Sa7Lc9uNRJOmxNwdmaVAmjwM8r7ZVLSHSegomKpeMqr1NstPjwW3sfuYAN12gMctP1AL
         ccLw==
X-Forwarded-Encrypted: i=1; AL+hErExWFRHJ/nwmjRpZqbPcHviHgoLDLVxaGxJGgSE31DBOgH2N7XbDND/jrW/jg7VvLQuwMa6jdURfg==@kvack.org
X-Gm-Message-State: AB4q+uHHBXz+W98FTJYJG00Lh1USFs/wZyzuTxwLg4ekD2DM/9ZFclV3
	DzCjUIXiyd9Bb6duCqTl/Zms6HvRSL9uGiMnimRSlWdSxyItz34CLurZ3ncjc3V6Ckz5QoJJYX0
	mr3NpMnXKmhHZm7h3Myr5U+5Dtt/ob6PsLCwffEhTh3mkzDaEmSVH
X-Gm-Gg: AZFdTZe3BiDIzx6Xkwcg/d5rzONV88A/14CbTN2tA5/KRr+CBVgtkCK6zA0sNERt59+
	Tzj1NsEIReqRqNNt0LgcQr7raXFja8hoWzAPJwV7easWZvVk7HBcJZDvQBjJiO78h7aKvH63SSG
	zmJJMsKxjZwuq9oSXZaY5v3PU0aKKGNoJE0v6HboV7b0kRX1WM70a/W8ITDdrSjyhPs9/Segfc9
	h/0IdJaCGzi5XvHpbo5qfzJ7DKnW/4oYUmuUz3h/irklcaSSzQDcJlYTL7z6f3p7S09UvDbsALC
	fSIEetX1L+3rEV3zpNXnehDhDN+DJJV7IxtjXTi2e8K+MMejP/U+ZVA+0U7TNvg+v6IVdT6HNrr
	fO+cRe+CclDOHUUfAByQFRfCG+ZoJYjES9ubuBSPkOzoo8Zk2tnwVnaOPyS3kTTF8nNspFk/nqw
	df7ABgk5jtYOkzImuC2x1CRxV4Oy1IKL7nDhAkNr12JQL0Lxgtbk1BXJU=
X-Received: by 2002:a05:6a00:420c:b0:886:31d3:51a2 with SMTP id d2e1a72fcca58-8f274e01fb9mr19601218b3a.39.1798622032543;
        Wed, 30 Dec 2026 01:13:52 -0800 (PST)
X-Received: by 2002:a05:6a00:420c:b0:886:31d3:51a2 with SMTP id d2e1a72fcca58-8f274e01fb9mr19601201b3a.39.1798622032013;
        Wed, 30 Dec 2026 01:13:52 -0800 (PST)
Received: from ?IPV6:2401:4900:1cc5:c01a:49d5:9548:e34f:8f57? ([2401:4900:1cc5:c01a:49d5:9548:e34f:8f57])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8f246097e7bsm24400972b3a.4.2026.12.30.01.13.42
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Wed, 30 Dec 2026 01:13:51 -0800 (PST)
Message-ID: <6b646775-df2f-47ec-88cf-3531236fb8cb@redhat.com>
Date: Wed, 30 Dec 2026 14:43:41 +0530
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v4 5/8] kho: expose handover status in sysfs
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
 <b8f31add18c9bab438f4f74f848b2fdcfb007fda.1798561164.git.chris@chrisdown.name>
From: Mukesh Pilaniya <mpilaniy@redhat.com>
In-Reply-To: <b8f31add18c9bab438f4f74f848b2fdcfb007fda.1798561164.git.chris@chrisdown.name>
X-Mimecast-Spam-Score: 0
X-Mimecast-MFC-PROC-ID: swjQ3BG1BdAHdjUNN290NrkQLAPi5uuYOWyPyalVgLk_1798622033
X-Mimecast-Originator: redhat.com
Content-Language: en-US
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Stat-Signature: 6yps9dtuzrmukuyccnkqa6gn3rrikbyj
X-Rspam-User:
X-Rspamd-Queue-Id: 00D53100009
X-Rspamd-Server: rspam09
X-Spam-Status: No, score=-23.4 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,
	MENTIONS_GIT_HOSTING,SPF_HELO_PASS,SPF_PASS,USER_AGENT_SANE_1
	autolearn=ham autolearn_force=no version=4.0.1
X-HE-Tag: 1798622035-416380
X-HE-Meta: U2FsdGVkX1/IoTShYPadLbJxwIQDuyR6mOHNccFwc+jzOPzpOMH21fNqPT6ONzxY9OEE99Ja2aNoHuD6EaZNaJo2IUQCmuf1cX+2/89dnIoSCW0E9qFyxVM4nI7CdX/55lcGV8GTTz2nUwwdIXh1yrestOW1kMIkYVfyCdqMx7rVXgM2GTBv08W6xUf4DevsmxQqRbMWnwss1Dv67tbtrWOeeW8fCTvPVMBC0emuNPfU78APpkXCnwwryW+8EHpuaoHoRganKn3GZ2xPNLC3dnHBccs9dEgtK0teqIX3IYJ3yb0VRQJTAUgw13OQr2eQWIh3CQ4bqiHF1KsAhHxNfant9qK+aZtK2N0r8bqB18CGPNVh8zooCvmdYGoNvKXR7R4u6gggY22szblnPCkOesYUd/Zcy9B5FX2R+X0KMF80FaocfFPukj5cMzb1JqOpVEu2FBYJlraGXwcp8x9duuf5kLo3TcEKoPuRZ8trWlnHYVqRbSbX+XfC7fF2vKZoSJcJ02ebyRVoDPcxL0/OSnX/Fe0mDSzqwYzSxd73BYcEAdljaH6U2FJ5BZ/5N2JM0j3u2XWGbQ/M0M8FaZaGmqZ98GOuRaold9qfAxnWv5KQBjsRUAJKeVzeI08G/keoN8J6qvkNCCzgeVXh6S6ggx7xK8gkrv0qT9PZa7i9dNqoLvXxSM6Ju2D67n/RhmeV90cRTwn+Mtu3gYC6BrX8w1hPcHU0avfHBaIxXfg4YmErtA55AzpspxdF1ApYFuRR0alSMnE/i4MjByyQczkVl16YhVhskovfeAAuM7qK+jrz/CQDSweVKd9Y8mwrM3v7Kz5V9z09HseBDFbEeHGxEleHM9lbbyS2mqy/0ujkyVXz2CNDV3mc0/NQu/96KJmSzGVef3Zld4dggfaqYE9Ghu7H2sKD4JWvLxeR52ZTDEyRPpLG5wBjX6xTm0rI2xZOaFbSaIqvTvCsCmnbCFW
 uMiktesr
 68CPwub+1Z5aDFXYyDgvHxiV3flEXp3si3G0p9K4nyuiIW0PxztL27PMUf6GAdCTakYKtKVrvM5ryvBbLPYNkkphoy7ItfnL2AWDnGmT0ja6FTfOP2VX85nUS3uEWhNjBZzddjIAAHYIafTwXw1eIeyWdHqR6M1jt5ik+CbaS5xW2kjKq3ahVnXCiInby+pa8OW4JFWVgr1ORKJkGHTWBAjzzs8tIv16S/wZQy0gAKv9PkRgRPdFqYObq7HlVRzrEMaOoA8Uu7dv4hmjOfDLHpA8DfE5mi5esAncNsbYYoFD4oI92B9hKEu2uwWAd2blI8voK69DUmL/Doiu7GDvgTdYFpaiL4ur/2dU5Vp3EmWSDGG9pyDDXZMz3ypd3Jm0TFNP0aSJGRmauC8x2SqCkf2Eipf/ZsGxImVRqIpeCKxkSQbcqdGGJnoFE0eBQ8T9cWXxfsJIe/Z1OIXxW9CuDtGYXjb2GIwUj1KU3gVuRxdJiKQyV8OHLGbw9oMrUDdMjpVlTxYim1woEFFUB2v7yKU4LnGj2qQtyOaNqUTyl4k+/qFJX1zpXWA4fs8hy1eH01UDg9A6IteZn6QnfIuNqNNqNLKWyhHkOfNmKMzpediw984/VEB7x1OIHnQCAR4maIVpVwEdBV5+WOAm0M6QxR89xcr0WpqHSYnU2hbFHTy2MvCx+saG1aMOi5LixgDWqo04dOHJrjh/rhWkXOnTHgZlYLBf5334CwXo98CE6Kf4klQaMUsXSaPVsgw==
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi Chris,

Thanks for the series; the new sysfs files will be really helpful for
fleet monitoring.

On 29/12/26 9:50 pm, Chris Down wrote:
> At Meta, our rollout needs to stop if the new kernel rejects the KHO
> handover. For example, if it doesn't recognise the handover FDT's
> compatible string, it can boot normally with all the preserved state
> lost. LUO's incoming/state reads "none", as on a cold boot. We log
> "disabling KHO revival", but our fleet collector reads procfs and sysfs
> and can't rely on kernel logs from every host.
> 
> Add /sys/kernel/kho/incoming/state so the collector can tell a rejected
> handover from an ordinary boot. "revived" means the kernel accepted the
> handover and reserved the preserved memory. LUO reports the outcome of
> restoring sessions separately.
> 
> The state starts as "none". kho_populate() sets it to "failed" as soon
> as it is called, and kho_memory_init() only sets it to "revived" once
> the preserved memory has been reserved, so the error paths in between
> don't need to touch it.
> 
> early_init_dt_check_kho() and add_kho() can also give up on a handover
> before they call kho_populate(), so they set it to "failed" themselves.
> For example, after a kexec from v7.3 an arm64 kernel finds
> linux,kho-scratch in the device tree instead of linux,kho-bootmem.
> 
> KHO has no sysfs directory yet, so this adds /sys/kernel/kho in its own
> file, kho_sysfs.c. kho_init() sets it up before checking whether KHO is
> enabled, because a rejected handover still needs to be reported even if
> it is disabled.
> 
> Signed-off-by: Chris Down <chris@chrisdown.name>
> ---
>  Documentation/ABI/testing/sysfs-kernel-kho    | 11 +++++
>  .../ABI/testing/sysfs-kernel-liveupdate       |  3 ++
>  Documentation/admin-guide/mm/kho.rst          |  8 +++
>  MAINTAINERS                                   |  1 +
>  arch/x86/kernel/setup.c                       |  1 +
>  drivers/of/fdt.c                              |  4 +-
>  include/linux/kexec_handover.h                |  3 ++
>  kernel/liveupdate/Makefile                    |  1 +
>  kernel/liveupdate/kho_core.c                  | 25 ++++++++++
>  kernel/liveupdate/kho_internal.h              | 14 ++++++
>  kernel/liveupdate/kho_sysfs.c                 | 49 +++++++++++++++++++
>  11 files changed, 119 insertions(+), 1 deletion(-)
>  create mode 100644 Documentation/ABI/testing/sysfs-kernel-kho
>  create mode 100644 kernel/liveupdate/kho_sysfs.c
> 
> diff --git a/Documentation/ABI/testing/sysfs-kernel-kho b/Documentation/ABI/testing/sysfs-kernel-kho
> new file mode 100644
> index 000000000000..a535a394ef44
> --- /dev/null
> +++ b/Documentation/ABI/testing/sysfs-kernel-kho
> @@ -0,0 +1,11 @@
> +What:		/sys/kernel/kho/incoming/state
> +Date:		Dec 2026
> +Contact:	liveupdate@lists.linux.dev
> +Description:	read only
> +		Status of the incoming KHO handover:
> +
> +		- "none": No handover was passed to this kernel.
> +		- "revived": The kernel accepted the handover and reserved
> +		  the preserved memory.
> +		- "failed": The kernel rejected the handover.
> +Users:		system monitoring
> diff --git a/Documentation/ABI/testing/sysfs-kernel-liveupdate b/Documentation/ABI/testing/sysfs-kernel-liveupdate
> index 63ad884ab34f..26f27c94990b 100644
> --- a/Documentation/ABI/testing/sysfs-kernel-liveupdate
> +++ b/Documentation/ABI/testing/sysfs-kernel-liveupdate
> @@ -19,6 +19,9 @@ Description:	read only
>  		- "deserialized": The sessions can be retrieved.
>  		- "failed": Deserialization failed. Opening /dev/liveupdate
>  		  returns -EIO.
> +
> +		See /sys/kernel/kho/incoming/state for the status of
> +		the underlying KHO handover.
>  Users:		system monitoring
>  
>  What:		/sys/kernel/liveupdate/incoming/sessions/count
> diff --git a/Documentation/admin-guide/mm/kho.rst b/Documentation/admin-guide/mm/kho.rst
> index 2535606a0d27..51ecf29599b8 100644
> --- a/Documentation/admin-guide/mm/kho.rst
> +++ b/Documentation/admin-guide/mm/kho.rst
> @@ -94,6 +94,14 @@ At scale, correlating crashes to the previous kernel version enables
>  faster root cause analysis when issues only occur in specific kernel
>  transition scenarios.
>  
> +sysfs Interfaces
> +================
> +
> +``/sys/kernel/kho/incoming/state``
> +    Status of the incoming KHO handover.
> +
> +See Documentation/ABI/testing/sysfs-kernel-kho for the sysfs ABI.
> +
>  debugfs Interfaces
>  ==================
>  
> diff --git a/MAINTAINERS b/MAINTAINERS
> index 875e1f32d5e7..7219e457b330 100644
> --- a/MAINTAINERS
> +++ b/MAINTAINERS
> @@ -14800,6 +14800,7 @@ L:	linux-mm@kvack.org
>  S:	Maintained
>  C:	irc://irc.oftc.net/liveupdate
>  T:	git git://git.kernel.org/pub/scm/linux/kernel/git/liveupdate/linux.git
> +F:	Documentation/ABI/testing/sysfs-kernel-kho
>  F:	Documentation/admin-guide/mm/kho.rst
>  F:	Documentation/core-api/kho/*
>  F:	drivers/of/kexec.c
> diff --git a/arch/x86/kernel/setup.c b/arch/x86/kernel/setup.c
> index 19fc8e1714e6..248f8f616954 100644
> --- a/arch/x86/kernel/setup.c
> +++ b/arch/x86/kernel/setup.c
> @@ -469,6 +469,7 @@ static void __init add_kho(u64 phys_addr, u32 data_len)
>  	if (!kho) {
>  		pr_warn("setup: failed to memremap kho data (0x%llx, 0x%llx)\n",
>  			addr, size);
> +		kho_set_incoming_failed();
>  		return;
>  	}
>  
> diff --git a/drivers/of/fdt.c b/drivers/of/fdt.c
> index ecc923102622..7dadaf44833f 100644
> --- a/drivers/of/fdt.c
> +++ b/drivers/of/fdt.c
> @@ -939,8 +939,10 @@ static void __init early_init_dt_check_kho(void)
>  		return;
>  
>  	if (!of_flat_dt_get_addr_size(node, "linux,kho-bootmem",
> -				      &bootmem_start, &bootmem_size))
> +				      &bootmem_start, &bootmem_size)) {
> +		kho_set_incoming_failed();
>  		return;
> +	}
Right now early_init_dt_check_kho() has two early returns without
marking the handover as failed:

  if (!of_flat_dt_get_addr_size(node, "linux,kho-fdt", ...))
      return;
  if (!of_flat_dt_get_addr_size(node, "linux,kho-bootmem", ...))
      return;

The patch only fixes the second one. The problem is
of_flat_dt_get_addr_size() returns false for both __not present__ and
__malformed__, so a truncated reg or a kexec from an older kernel that
used linux,kho-scratch leaves the handover silently as none
instead of failed. A collector watching /sys/kernel/kho/incoming/state
would then confuse a rejected handover with a clean cold boot - which is
exactly what this new file is meant to catch.

The fix you discussed with Pasha (check that both properties exist
with of_get_flat_dt_prop() first, then go to set_failed) should handle
it nicely on arm64. The x86 side in setup.c looks good already.


>  
>  	kho_populate(fdt_start, fdt_size, bootmem_start, bootmem_size);
>  }
> diff --git a/include/linux/kexec_handover.h b/include/linux/kexec_handover.h
> index a20456b8da20..329a4b750384 100644
> --- a/include/linux/kexec_handover.h
> +++ b/include/linux/kexec_handover.h
> @@ -38,6 +38,7 @@ void kho_memory_init_early(void);
>  
>  void kho_populate(phys_addr_t fdt_phys, u64 fdt_len, phys_addr_t bootmem_phys,
>  		  u64 bootmem_len);
> +void kho_set_incoming_failed(void);
>  
>  bool kho_bootmem_overlap(phys_addr_t phys, size_t size);
>  
> @@ -127,6 +128,8 @@ static inline void kho_populate(phys_addr_t fdt_phys, u64 fdt_len,
>  {
>  }
>  
> +static inline void kho_set_incoming_failed(void) { }
> +
>  static inline bool kho_bootmem_overlap(phys_addr_t phys, size_t size)
>  {
>  	return false;
> diff --git a/kernel/liveupdate/Makefile b/kernel/liveupdate/Makefile
> index 9e339f70cdcc..4bf545ae6e9b 100644
> --- a/kernel/liveupdate/Makefile
> +++ b/kernel/liveupdate/Makefile
> @@ -5,6 +5,7 @@ kho-y :=								\
>  		kho_block.o
>  
>  kho-$(CONFIG_KEXEC_HANDOVER_DEBUGFS) += kho_debugfs.o
> +kho-$(CONFIG_SYSFS)			+= kho_sysfs.o
>  
>  obj-$(CONFIG_KEXEC_HANDOVER)		+= kho.o
>  
> diff --git a/kernel/liveupdate/kho_core.c b/kernel/liveupdate/kho_core.c
> index 22e4d11052cc..4031d6fd523a 100644
> --- a/kernel/liveupdate/kho_core.c
> +++ b/kernel/liveupdate/kho_core.c
> @@ -102,11 +102,13 @@ struct kho_in {
>  	phys_addr_t bootmem_phys;
>  	char previous_release[__NEW_UTS_LEN + 1];
>  	u32 kexec_count;
> +	enum kho_incoming_state state;
>  	struct kho_debugfs dbg;
>  	struct kho_radix_tree radix_tree;
>  };
>  
>  static struct kho_in kho_in = {
> +	.state = KHO_INCOMING_NONE,
>  };
>  
>  static const void *kho_get_fdt(void)
> @@ -1782,6 +1784,11 @@ static __init int kho_out_fdt_setup(void)
>  	return err;
>  }
>  
> +enum kho_incoming_state kho_in_state(void)
> +{
> +	return kho_in.state;
> +}
> +
>  static void __init kho_in_kexec_metadata(void)
>  {
>  	struct kho_kexec_metadata *metadata;
> @@ -1918,6 +1925,10 @@ static __init int kho_init(void)
>  	if (kho_in.bootmem_phys)
>  		kho_account_incoming_bootmem();
>  
> +	/* A handover still needs to be reported when KHO is disabled */
> +	if (kho_sysfs_init())
> +		pr_warn("failed to create /sys/kernel/kho\n");
> +
>  	if (!kho_enable)
>  		return 0;
>  
> @@ -2037,6 +2048,9 @@ void __init kho_memory_init(void)
>  
>  	if (is_kho_boot()) {
>  		kho_mem_retrieve();
> +		/* kho_mem_retrieve() drops the handover if it fails */
> +		if (is_kho_boot())
> +			kho_in.state = KHO_INCOMING_REVIVED;
>  		return;
>  	}
>  
> @@ -2048,6 +2062,11 @@ void __init kho_memory_init(void)
>  		kho_reserve_bootmem();
>  }
>  
> +void __init kho_set_incoming_failed(void)
> +{
> +	kho_in.state = KHO_INCOMING_FAILED;
> +}
> +
>  void __init kho_populate(phys_addr_t fdt_phys, u64 fdt_len,
>  			 phys_addr_t bootmem_phys, u64 bootmem_len)
>  {
> @@ -2058,6 +2077,12 @@ void __init kho_populate(phys_addr_t fdt_phys, u64 fdt_len,
>  	bool populated = false;
>  	int err;
>  
> +	/*
> +	 * A handover was passed, so report it as failed until
> +	 * kho_memory_init() has reserved the preserved memory.
> +	 */
> +	kho_set_incoming_failed();
> +
>  	/* Validate the input FDT */
>  	fdt = early_memremap(fdt_phys, fdt_len);
>  	if (!fdt) {
> diff --git a/kernel/liveupdate/kho_internal.h b/kernel/liveupdate/kho_internal.h
> index 5c3cc7ad784b..7ca0338cce4a 100644
> --- a/kernel/liveupdate/kho_internal.h
> +++ b/kernel/liveupdate/kho_internal.h
> @@ -22,6 +22,14 @@ struct kho_debugfs {};
>  extern struct kho_bootmem *kho_bootmem;
>  extern unsigned int kho_bootmem_cnt;
>  
> +enum kho_incoming_state {
> +	KHO_INCOMING_NONE,
> +	KHO_INCOMING_REVIVED,
> +	KHO_INCOMING_FAILED,
> +};
> +
> +enum kho_incoming_state kho_in_state(void);
> +
>  #ifdef CONFIG_KEXEC_HANDOVER_DEBUGFS
>  void kho_debugfs_init(void);
>  void kho_in_debugfs_init(struct kho_debugfs *dbg, const void *fdt);
> @@ -41,4 +49,10 @@ static inline void kho_debugfs_blob_remove(struct kho_debugfs *dbg,
>  					   void *blob) { }
>  #endif /* CONFIG_KEXEC_HANDOVER_DEBUGFS */
>  
> +#ifdef CONFIG_SYSFS
> +int kho_sysfs_init(void);
> +#else
> +static inline int kho_sysfs_init(void) { return 0; }
> +#endif
> +
>  #endif /* LINUX_KHO_INTERNAL_H */
> diff --git a/kernel/liveupdate/kho_sysfs.c b/kernel/liveupdate/kho_sysfs.c
> new file mode 100644
> index 000000000000..ca6d17233117
> --- /dev/null
> +++ b/kernel/liveupdate/kho_sysfs.c
> @@ -0,0 +1,49 @@
> +// SPDX-License-Identifier: GPL-2.0-only
> +/*
> + * kho_sysfs.c - kexec handover sysfs interfaces
> + */
> +
> +#include <linux/errno.h>
> +#include <linux/init.h>
> +#include <linux/kobject.h>
> +#include <linux/sysfs.h>
> +#include "kho_internal.h"
> +
> +static const char * const kho_incoming_state_names[] = {
> +	[KHO_INCOMING_NONE]	= "none",
> +	[KHO_INCOMING_REVIVED]	= "revived",
> +	[KHO_INCOMING_FAILED]	= "failed",
> +};
> +
> +static ssize_t state_show(struct kobject *kobj, struct kobj_attribute *attr,
> +			  char *buf)
> +{
> +	return sysfs_emit(buf, "%s\n", kho_incoming_state_names[kho_in_state()]);
> +}
> +static struct kobj_attribute state_attr = __ATTR_RO(state);
> +
> +static struct attribute *incoming_attrs[] = {
> +	&state_attr.attr,
> +	NULL
> +};
> +
> +static const struct attribute_group incoming_group = {
> +	.name	= "incoming",
> +	.attrs	= incoming_attrs,
> +};
> +
> +int __init kho_sysfs_init(void)
> +{
> +	struct kobject *kho_kobj;
> +	int err;
> +
> +	kho_kobj = kobject_create_and_add("kho", kernel_kobj);
> +	if (!kho_kobj)
> +		return -ENOMEM;
> +
> +	err = sysfs_create_group(kho_kobj, &incoming_group);
> +	if (err)
> +		kobject_put(kho_kobj);
> +
> +	return err;
> +}

-- 
Regards,
Mukesh Pilaniya


