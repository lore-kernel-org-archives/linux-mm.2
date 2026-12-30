Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id B3A28606A684
	for <linux-mm@archiver.kernel.org>; Wed, 30 Dec 2026 09:17:53 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=OUqHcOmg
Received: by kanga.kvack.org (Postfix)
	id CDCBE6B05B0; Wed, 30 Dec 2026 04:17:52 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id CB6AA6B05B1; Wed, 30 Dec 2026 04:17:52 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id BC9BF6B05B2; Wed, 30 Dec 2026 04:17:52 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0011.hostedemail.com [216.40.44.11])
	by kanga.kvack.org (Postfix) with ESMTP id 935F96B05B0
	for <linux-mm@kvack.org>; Wed, 30 Dec 2026 04:17:52 -0500 (EST)
Received: from smtpin07.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay05.hostedemail.com (Postfix) with ESMTP id 11C4F40B49
	for <linux-mm@kvack.org>; Wed, 30 Dec 2026 09:17:52 +0000 (UTC)
X-FDA: 85600097184.07.2834CE8
Received: from us-smtp-delivery-124.mimecast.com (us-smtp-delivery-124.mimecast.com [170.10.133.124])
	by imf02.hostedemail.com (Postfix) with ESMTP id A5AB980002
	for <linux-mm@kvack.org>; Wed, 30 Dec 2026 09:17:49 +0000 (UTC)
Authentication-Results: imf02.hostedemail.com;
	dkim=pass header.d=redhat.com header.s=mimecast20190719 header.b=OUqHcOmg;
	spf=pass (imf02.hostedemail.com: domain of mpilaniy@redhat.com designates 170.10.133.124 as permitted sender) smtp.mailfrom=mpilaniy@redhat.com;
	dmarc=pass (policy=quarantine) header.from=redhat.com
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1798622269;
	b=kXzCFNE6SQgvfJybT5waDwZ3pGg40cg5tnMq2lm5hsVU12vl45SnAdoxV/Y5ZZqjLLv9vJ
	ywJ5PDwCcbzHX8tgGnyK2vGiIBmD9zpHIPY6bHfZnHxpBoZfb92g4kL/FRIkTiE3uSsXcr
	wiakf+0hZnfoV8LpuJSKom7qzhyIxz4=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1798622269;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=W12SOsHaTtTlvA5BPdV6NCBpWsAgxayeGBJqIsksFX8=;
	b=C3oMmoVO5OnXgmeRg1+ceTPJMsnAcAiPIPRzcbTl+51e/xUShRMxrMcqoJVoXcqc4t88Sm
	FEYOcCjIkaCNBH9nEQyP8KY0TJbs81iIE0eF10hZsqxC6L6maod6MN+f+qdJzd682R7O2/
	Hphzm52B6vtHH86bQJO8cIhp02v3GGM=
ARC-Authentication-Results: i=1;
	imf02.hostedemail.com;
	dkim=pass header.d=redhat.com header.s=mimecast20190719 header.b=OUqHcOmg;
	spf=pass (imf02.hostedemail.com: domain of mpilaniy@redhat.com designates 170.10.133.124 as permitted sender) smtp.mailfrom=mpilaniy@redhat.com;
	dmarc=pass (policy=quarantine) header.from=redhat.com
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
	s=mimecast20190719; t=1798622269;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=W12SOsHaTtTlvA5BPdV6NCBpWsAgxayeGBJqIsksFX8=;
	b=OUqHcOmgkvYgWVqZH/Gsfdh+R9V3EOF1/BIC6PclmECLdM/ftnsAz4TPmByxCtt5BhxvI1
	Q3TLP24UTqZksmWGk3UOPKf70lklZ43baJnGIqWdCwfRl0xOcbLmBeFPuKMKLsVQmKOi4z
	GsRy/UGRI7HskGFl6xjM8YhD3Q25eq4=
Received: from mail-pj1-f69.google.com (mail-pj1-f69.google.com
 [209.85.216.69]) by relay.mimecast.com with ESMTP with STARTTLS
 (version=TLSv1.3, cipher=TLS_AES_256_GCM_SHA384) id
 us-mta-540-UZ18kNzTNvKIuTAQjS5qvA-1; Wed, 30 Dec 2026 09:17:47 +0000
X-MC-Unique: UZ18kNzTNvKIuTAQjS5qvA-1
X-Mimecast-MFC-AGG-ID: UZ18kNzTNvKIuTAQjS5qvA_1798622266
Received: by mail-pj1-f69.google.com with SMTP id 98e67ed59e1d1-3b49dd1e77cso6139301a91.0
        for <linux-mm@kvack.org>; Wed, 30 Dec 2026 01:17:46 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798622266; x=1799227066;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=W12SOsHaTtTlvA5BPdV6NCBpWsAgxayeGBJqIsksFX8=;
        b=WcpB15M7XuG+BEWVEEiIDDdDbW5wZjAyMOvJTe2yjYaIK3weG0oKu5v/24zoM0K+MX
         Nc9J3CvnSFKge/WOO2Q8a9mw40Rv2de3Q9xguXD0ib0bPANq9r71LaQUsyec/Wrq/v2P
         0GMfnjAILIH8MxCX1c8I4xWNI1wlmsF47pWsK93YDkcXCzfXxSc8GbjviXU/4sGPvhuP
         sYSfOM4bqKhhzsSv/E9mgEVdp/Cuog01AFD3ZAEEVOKykWGk/b41FRGExLxzejWKpiAf
         memyp5yeH98aC57GqB8bClpg8AZTXSk4iS3UXqUSu7C2vcKFIQDoQ1inF4TH0rSV5FDo
         cvKA==
X-Forwarded-Encrypted: i=1; AL+hErF4VE3BCZ4eIVtfSSZEcbRxphHZieARbctDoG5Ftim1zjO/Vq2ZB07vL9Gfp/aPwEepKmQTBGFmQg==@kvack.org
X-Gm-Message-State: AB4q+uEL84wxSkvJKdwsMLKPTZR91GesQCI/ULeg8MQUaTfGbTL9JsSM
	xSMvppcY38WA3mCJelWvMeaTsGzj05tf2TEt0oXpNpdQUYrcyC1hJg/3HQWxHZ4XfsLdK879/tO
	hNq1B9cCRNzad6DQxRA6mAseBOBd+iuwZUPIekRAmmsOeloxLUxpI
X-Gm-Gg: AZFdTZdbDc8osJRc2JJ2W5sRza4BWZh4bh5SD31nV2zA9AUFSLtEoRYF+kJKLLp2ToG
	v6rd0OVH+xRtRTum3GAO2eapleO5lM7qVpd9ltaQQlTRGkelcvxK58li2Z8faAXYtNUywGpJum/
	5XfkaRhPlw9F9zxIWKbMnYvw6YKO7qNcvDQJflH+RyNWsWY3Iytb1mf38UsTkaLyY8q5je1uyPI
	x/M+55ilnOogdUN5uVAWyrwhITJF4kPcJvtZIHLCoICYIBmHfOucyNdnT/NZjjoAhbGcNuzD9Wj
	c0VaTXhRQmeMmyDj4zXtwTTzewllG2ZomLnginAF3q7Np79bmf8iX5yzYIF4Z8QETQjrVO+NgNk
	zFKvpc8QCOj6OoHBcgywLgmhPBZHotrCvzGyeK/P2pwZ7MnnNe+aonzgbUSgCx/TeFjgnqg3Daf
	92SUVRaJlNRapht/8E8Ucp+x/9j6CU9Jhtu9jI+sDwvoxQVOxV3x/UqZM=
X-Received: by 2002:a17:90b:3bcb:b0:3b5:4f49:b828 with SMTP id 98e67ed59e1d1-3bbbb7d1171mr21314527a91.67.1798622265733;
        Wed, 30 Dec 2026 01:17:45 -0800 (PST)
X-Received: by 2002:a17:90b:3bcb:b0:3b5:4f49:b828 with SMTP id 98e67ed59e1d1-3bbbb7d1171mr21314493a91.67.1798622265176;
        Wed, 30 Dec 2026 01:17:45 -0800 (PST)
Received: from ?IPV6:2401:4900:1cc5:c01a:49d5:9548:e34f:8f57? ([2401:4900:1cc5:c01a:49d5:9548:e34f:8f57])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3bcb91874e2sm8718479a91.7.2026.12.30.01.17.35
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Wed, 30 Dec 2026 01:17:44 -0800 (PST)
Message-ID: <9576ccdf-e2c3-41e3-a0b1-0cf5a92ad2ea@redhat.com>
Date: Wed, 30 Dec 2026 14:47:34 +0530
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v4 2/8] liveupdate: expose incoming session state in sysfs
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
 <9f058b8bf37126f1a03153092c28f2e90364821a.1798561164.git.chris@chrisdown.name>
From: Mukesh Pilaniya <mpilaniy@redhat.com>
In-Reply-To: <9f058b8bf37126f1a03153092c28f2e90364821a.1798561164.git.chris@chrisdown.name>
X-Mimecast-Spam-Score: 0
X-Mimecast-MFC-PROC-ID: bJuCxIoWMVcKt0ztdMbR-CCLvkaAtHNK8ZHZiM9-YvY_1798622266
X-Mimecast-Originator: redhat.com
Content-Language: en-US
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Rspamd-Server: rspam12
X-Rspamd-Queue-Id: A5AB980002
X-Rspam-User:
X-Stat-Signature: bhenrt3nhp9s6t3d35itnxqeihwiyhdq
X-Spam-Status: No, score=-23.4 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,
	MENTIONS_GIT_HOSTING,SPF_HELO_PASS,SPF_PASS,USER_AGENT_SANE_1
	autolearn=ham autolearn_force=no version=4.0.1
X-HE-Tag: 1798622269-20054
X-HE-Meta: U2FsdGVkX18v/fhOJK/fV5trccyYGwJtm7S93Oyjl86b1ye7bXWswNZaH9H3NSGi0f5LIP52Nc3iWHI0LDhsSklRcwe8cjZpiNZLqxhD1/MyTvDgzmpN4uDkgBbTQDuBUYl2B9ST6BQLc06pBdfsSNSY8h/LMi8qcQqycF2o7dFd+LJjjp0iWsVYJIl68LnPza0OULFp3SMft29BuWcvMFFkfpxSOwYgLAOb62wug61aXpemmmFXhYgow2rZ47ehUQ2L0O0frOp2Dr9/BWXAoFmwmTzLKIKIiTtaEPnArY5PbQHgCRmBn60JKFP7Cl8DOtm01hRq3F6WG5WZ9f4tonVVQo7EvA5ucpX/smcGbUJcSHltgervsk940snXw0/2zIoVMyYRzinB01/2gov2JKYBM2KSsmD8Ey3lf5XhtXx4chXJDdeNijQ/zHIdxJnpGjzsEqgqDN2894qx9cuJkJi+7ahyH+95wZCHVgZjKYIMFPlTH8MP7N9D1q/NhHTUrXafW3M8dIKuaSV3tNN90xhbIfuUAtvrYqGPWj4OCt58yzp03NuoKwipIDcwkN4+yTQyvFwFpYrU5aXHjEjz44dc6vLv5OVBD14g5wpSvD7WJ9ZfMQSxs/2bJAn7SYngaLhb/KQqQq19EKitLxrC+w7h26kLuSM2ZRsooxfiBZ9nPd9PXk6PVyVG87tRnKX7vFBGFXykQ6SQ7xkZfeP//w0m2yqStuM1wZGeTN+Iaod3VyGK7mqI7cwZVoyrP0RdIh0uZBMt4som2Zvt7/H6PEOBLD/riBYEVNi7/WH9Kv841Llg2DnOc1gZv8TcAE+DWDkcdC7+bdEIqq5MzWwGjKi/grU08m+5RX+u3GUbCFrbxOXBUGJiilBVVq3LcKg2A7qoMkUzNXMUqCPO8Kg3qflSE41OCl1BffLBBCWfthWyiJGXUnacsy1vnHYw0xUR6ZhwQOOtCCHPYepXvl/
 rkTZa6q5
 kfj9f18EvfmVghU//Lr0eTXzBV+ONX9C3w5Fw7KFimhyUsteTWu/mpTRhpmwSmwi3kymojuekxY72P2jxaROAw0oRXlF4hk++BHzbtZh/rpXV+OYFMHKvAeH+BmkvvHALes4PjunTTNf1gMm0MiJbfDVNdNI4JR1mKtPzc4azLDtCcHOguEuuriBErCA3uVPPuMo0gEM/ufiuAhD3srh8j4uGte6jPqTll+JNqTlfvz1pv9mXumES0D3+ZwICbUcSGGXzQRYJIdrJHQWoTwZck+tl548W7D3CLej6px1rgorCvYcSA6Bg1aPeKSWUIqN0HxHNFc1AYcn0aiUs1F37lX1TbcKdE2TXEl3Lf+G2uF6U9wNTXukVpabnqMMhLf11EDfpeSHKPLkZmYoTiMXYt+jhTbzFn5MRIASwi5hUYvUen9dYfEPOPi3ByYF1Xdmg6rqGzumqoMoZfRFgPZWZC0TcZJ3Zp4fybZ97ox7OTw7sDBGvIU5mlYLp4ChBYHBGxnKTM7LeljyYYaDiCbZmhWplPLIkcCfhEp4avqilqlB7nuNcU3OW9ujB3s5PhK9e/HcOm9e9h3AEDHwk6tKxyG3Iq+pPMeUpRBK0hZIbjeNm0RxsdWZ/ImIousQZSpaNYDMVtmhe37wNf+3Q9aAaotHYFwSa7zKhLDVQD/vrJ8EsIVg=
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1



On 29/12/26 9:50 pm, Chris Down wrote:
> At Meta, we want to use live update to upgrade hypervisors in place and
> preserve service fd stores across systemctl kexec. Our kernel rollout
> stops automatically when host health checks fail, and it needs to stop
> if the new kernel can't give back state that a VMM or service handed
> over.
> 
> Today only the process that opens /dev/liveupdate learns whether the
> incoming sessions could be deserialised. Opening /dev/liveupdate to
> check would itself trigger deserialisation on the first open and can get
> in the way of the real restorer because the device is exclusive-open.
> The collector polls procfs and sysfs, so it needs a result it can read
> after the event.
> 
> Expose the incoming deserialisation state as
> /sys/kernel/liveupdate/incoming/state, so a collector can stop the
> rollout on state=failed.
> 
> LUO has no sysfs directory yet, so this adds /sys/kernel/liveupdate in
> its own file, luo_sysfs.c. incoming/ is a kobject of its own rather than
> an attribute group, so that the next patch can add directories below it.
> 
> Signed-off-by: Chris Down <chris@chrisdown.name>
Reviewed-by: Mukesh Pilaniya <mpilaniy@redhat.com>

> ---
>  .../ABI/testing/sysfs-kernel-liveupdate       | 22 +++++++
>  MAINTAINERS                                   |  1 +
>  kernel/liveupdate/Makefile                    |  2 +
>  kernel/liveupdate/luo_core.c                  | 11 +++-
>  kernel/liveupdate/luo_internal.h              | 30 +++++++++
>  kernel/liveupdate/luo_session.c               |  3 +
>  kernel/liveupdate/luo_sysfs.c                 | 65 +++++++++++++++++++
>  7 files changed, 132 insertions(+), 2 deletions(-)
>  create mode 100644 Documentation/ABI/testing/sysfs-kernel-liveupdate
>  create mode 100644 kernel/liveupdate/luo_sysfs.c
> 
> diff --git a/Documentation/ABI/testing/sysfs-kernel-liveupdate b/Documentation/ABI/testing/sysfs-kernel-liveupdate
> new file mode 100644
> index 000000000000..1e01b9daebb0
> --- /dev/null
> +++ b/Documentation/ABI/testing/sysfs-kernel-liveupdate
> @@ -0,0 +1,22 @@
> +What:		/sys/kernel/liveupdate/incoming/
> +Date:		Dec 2026
> +Contact:	liveupdate@lists.linux.dev
> +Description:
> +		Incoming Live Update Orchestrator (LUO) state.
> +		Present when live update is enabled. Each attribute is read
> +		independently.
> +Users:		system monitoring
> +
> +What:		/sys/kernel/liveupdate/incoming/state
> +Date:		Dec 2026
> +Contact:	liveupdate@lists.linux.dev
> +Description:	read only
> +		Status of incoming LUO sessions:
> +
> +		- "none": No sessions were handed over.
> +		- "pending": Deserialization has not finished. It starts on
> +		  the first open of /dev/liveupdate.
> +		- "deserialized": The sessions can be retrieved.
> +		- "failed": Deserialization failed. Opening /dev/liveupdate
> +		  returns -EIO.
> +Users:		system monitoring
> diff --git a/MAINTAINERS b/MAINTAINERS
> index bbd8d7748bd7..875e1f32d5e7 100644
> --- a/MAINTAINERS
> +++ b/MAINTAINERS
> @@ -15546,6 +15546,7 @@ L:	linux-kernel@vger.kernel.org
>  S:	Maintained
>  C:	irc://irc.oftc.net/liveupdate
>  T:	git git://git.kernel.org/pub/scm/linux/kernel/git/liveupdate/linux.git
> +F:	Documentation/ABI/testing/sysfs-kernel-liveupdate
>  F:	Documentation/core-api/liveupdate.rst
>  F:	Documentation/mm/memfd_preservation.rst
>  F:	Documentation/userspace-api/liveupdate.rst
> diff --git a/kernel/liveupdate/Makefile b/kernel/liveupdate/Makefile
> index b73e19587f7f..9e339f70cdcc 100644
> --- a/kernel/liveupdate/Makefile
> +++ b/kernel/liveupdate/Makefile
> @@ -14,4 +14,6 @@ luo-y :=								\
>  		luo_flb.o						\
>  		luo_session.o
>  
> +luo-$(CONFIG_SYSFS)			+= luo_sysfs.o
> +
>  obj-$(CONFIG_LIVEUPDATE)		+= luo.o
> diff --git a/kernel/liveupdate/luo_core.c b/kernel/liveupdate/luo_core.c
> index 34422b81beaf..27289ad969d2 100644
> --- a/kernel/liveupdate/luo_core.c
> +++ b/kernel/liveupdate/luo_core.c
> @@ -75,6 +75,8 @@ static struct {
>   */
>  DECLARE_RWSEM(luo_register_rwlock);
>  
> +struct luo_incoming luo_incoming;
> +
>  static int __init early_liveupdate_param(char *buf)
>  {
>  	return kstrtobool(buf, &luo_global.enabled);
> @@ -198,10 +200,15 @@ static int __init luo_late_startup(void)
>  		return 0;
>  
>  	err = luo_state_setup();
> -	if (err)
> +	if (err) {
>  		luo_global.enabled = false;
> +		return err;
> +	}
>  
> -	return err;
> +	if (luo_sysfs_init())
> +		pr_warn("failed to create /sys/kernel/liveupdate\n");
> +
> +	return 0;
>  }
>  late_initcall(luo_late_startup);
>  
> diff --git a/kernel/liveupdate/luo_internal.h b/kernel/liveupdate/luo_internal.h
> index 6c034be2d390..7022854febda 100644
> --- a/kernel/liveupdate/luo_internal.h
> +++ b/kernel/liveupdate/luo_internal.h
> @@ -77,6 +77,30 @@ struct luo_session {
>  
>  extern struct rw_semaphore luo_register_rwlock;
>  
> +/**
> + * enum luo_incoming_state - Deserialization state of incoming sessions
> + * @LUO_INCOMING_NONE: No incoming sessions.
> + * @LUO_INCOMING_PENDING: Deserialization has not finished.
> + * @LUO_INCOMING_DESERIALIZED: Sessions are ready to retrieve.
> + * @LUO_INCOMING_FAILED: Deserialization failed.
> + */
> +enum luo_incoming_state {
> +	LUO_INCOMING_NONE,
> +	LUO_INCOMING_PENDING,
> +	LUO_INCOMING_DESERIALIZED,
> +	LUO_INCOMING_FAILED,
> +};
> +
> +/**
> + * struct luo_incoming - Incoming session state
> + * @state: Deserialization state.
> + */
> +struct luo_incoming {
> +	enum luo_incoming_state state;
> +};
> +
> +extern struct luo_incoming luo_incoming;
> +
>  static inline struct liveupdate_session *luo_session_from_file_set(struct luo_file_set *file_set)
>  {
>  	struct luo_session *session;
> @@ -123,6 +147,12 @@ int __init luo_flb_setup_outgoing(u64 *flbs_pa);
>  void __init luo_flb_setup_incoming(u64 flbs_pa);
>  void luo_flb_serialize(void);
>  
> +#ifdef CONFIG_SYSFS
> +int luo_sysfs_init(void);
> +#else
> +static inline int luo_sysfs_init(void) { return 0; }
> +#endif
> +
>  #ifdef CONFIG_LIVEUPDATE_TEST
>  void liveupdate_test_register(struct liveupdate_file_handler *fh);
>  #else
> diff --git a/kernel/liveupdate/luo_session.c b/kernel/liveupdate/luo_session.c
> index 6ea2d3d36f70..d4e895cdbae9 100644
> --- a/kernel/liveupdate/luo_session.c
> +++ b/kernel/liveupdate/luo_session.c
> @@ -547,6 +547,7 @@ int __init luo_session_setup_incoming(u64 sessions_pa)
>  		return err;
>  
>  	sh->active = true;
> +	luo_incoming.state = LUO_INCOMING_PENDING;
>  	return 0;
>  }
>  
> @@ -624,12 +625,14 @@ int luo_session_deserialize(void)
>  	}
>  
>  	kho_block_set_destroy(&sh->block_set);
> +	WRITE_ONCE(luo_incoming.state, LUO_INCOMING_DESERIALIZED);
>  
>  	return 0;
>  
>  save_err:
>  	kho_block_set_destroy(&sh->block_set);
>  	saved_err = err;
> +	WRITE_ONCE(luo_incoming.state, LUO_INCOMING_FAILED);
>  	return err;
>  }
>  
> diff --git a/kernel/liveupdate/luo_sysfs.c b/kernel/liveupdate/luo_sysfs.c
> new file mode 100644
> index 000000000000..87b423ac8c2b
> --- /dev/null
> +++ b/kernel/liveupdate/luo_sysfs.c
> @@ -0,0 +1,65 @@
> +// SPDX-License-Identifier: GPL-2.0-only
> +
> +#include <linux/errno.h>
> +#include <linux/init.h>
> +#include <linux/kobject.h>
> +#include <linux/sysfs.h>
> +#include "luo_internal.h"
> +
> +static const char * const luo_incoming_state_names[] = {
> +	[LUO_INCOMING_NONE]		= "none",
> +	[LUO_INCOMING_PENDING]		= "pending",
> +	[LUO_INCOMING_DESERIALIZED]	= "deserialized",
> +	[LUO_INCOMING_FAILED]		= "failed",
> +};
> +
> +static ssize_t state_show(struct kobject *kobj, struct kobj_attribute *attr,
> +			  char *buf)
> +{
> +	enum luo_incoming_state state = READ_ONCE(luo_incoming.state);
> +
> +	return sysfs_emit(buf, "%s\n", luo_incoming_state_names[state]);
> +}
> +static struct kobj_attribute state_attr = __ATTR_RO(state);
> +
> +static struct attribute *incoming_attrs[] = {
> +	&state_attr.attr,
> +	NULL
> +};
> +
> +static const struct attribute_group incoming_group = {
> +	.attrs	= incoming_attrs,
> +};
> +
> +static const struct attribute_group *incoming_groups[] = {
> +	&incoming_group,
> +	NULL
> +};
> +
> +int __init luo_sysfs_init(void)
> +{
> +	struct kobject *luo_kobj, *incoming_kobj;
> +	int err;
> +
> +	luo_kobj = kobject_create_and_add("liveupdate", kernel_kobj);
> +	if (!luo_kobj)
> +		return -ENOMEM;
> +
> +	incoming_kobj = kobject_create_and_add("incoming", luo_kobj);
> +	if (!incoming_kobj) {
> +		err = -ENOMEM;
> +		goto err_put_luo;
> +	}
> +
> +	err = sysfs_create_groups(incoming_kobj, incoming_groups);
> +	if (err)
> +		goto err_put_incoming;
> +
> +	return 0;
> +
> +err_put_incoming:
> +	kobject_put(incoming_kobj);
> +err_put_luo:
> +	kobject_put(luo_kobj);
> +	return err;
> +}

-- 
Regards,
Mukesh Pilaniya


