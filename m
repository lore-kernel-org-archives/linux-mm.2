Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 17459606A31A
	for <linux-mm@archiver.kernel.org>; Mon, 21 Dec 2026 21:36:14 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Ndt6Kxxf
Received: by kanga.kvack.org (Postfix)
	id 49DF06B05B3; Mon, 21 Dec 2026 16:36:00 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 4756C6B05B5; Mon, 21 Dec 2026 16:36:00 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 313AC6B05B3; Mon, 21 Dec 2026 16:36:00 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0010.hostedemail.com [216.40.44.10])
	by kanga.kvack.org (Postfix) with ESMTP id EA2876B05B3
	for <linux-mm@kvack.org>; Mon, 21 Dec 2026 16:35:59 -0500 (EST)
Received: from smtpin10.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay10.hostedemail.com (Postfix) with ESMTP id 95A0CC16BB
	for <linux-mm@kvack.org>; Mon, 21 Dec 2026 21:35:55 +0000 (UTC)
X-FDA: 85569297870.10.BC15CE1
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
	by imf16.hostedemail.com (Postfix) with ESMTP id B1D1B18000D
	for <linux-mm@kvack.org>; Mon, 21 Dec 2026 21:35:53 +0000 (UTC)
Authentication-Results: imf16.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=Ndt6Kxxf;
	spf=pass (imf16.hostedemail.com: domain of tatashin@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=tatashin@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1797888953;
	b=TEB+mcmoK0pbYkvvNDa8oQ7j0aWY2q477oJZVBT+2uCKjBuX6iJ5GI+Et0gqkIQb31Uro0
	F1V1A0W1yVoaUgPIcCNGvDL7AMHnnOYLs5f7NF00FIHPa9//ffSvywdkvz6ILlzxhRlScf
	of/fPW5T7Q41jvnrm8a1TAMp+eYxVUY=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1797888953;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=hrVxxTQvPbZWTZfljjtdYGi/l7YYoYFxutc9rgW+GtE=;
	b=MUKXCvuc0M3U4lH2TBUBHIu0ktDmhm2f76CPSFsdealX3wf50oIOepEIvzRYToXKNETLRY
	1C9/aYVtkWUkn9SjIBk1skyGx9QJpVkKiRL2q4mcgJM7qjDoXHx2sRhcoE2iAOT/XUld8E
	d+CTnGI19pINcGcJyZsJiKKcYq212fA=
ARC-Authentication-Results: i=1;
	imf16.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=Ndt6Kxxf;
	spf=pass (imf16.hostedemail.com: domain of tatashin@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=tatashin@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 09E7744D7B;
	Mon, 21 Dec 2026 21:35:53 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id DD8CD1F000D9;
	Mon, 21 Dec 2026 21:35:51 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797888952;
	bh=hrVxxTQvPbZWTZfljjtdYGi/l7YYoYFxutc9rgW+GtE=;
	h=Subject:From:To:Cc:In-Reply-To:References:Date;
	b=Ndt6Kxxfk3mppxpzfFI18Vh96YBvETLDkqB66jJzDH6wnt0FY1sMaH3SWegXT8P1h
	 g4ZEwfNkvScR72yVgdwNZwevtMGfR3oHOiJ7NKmEflbLJMWEpGh9PTBsVDgYEAXvSR
	 /YVsdwiLcHyyIRTPnx/5MwiTQOhBJvW6O3NPbtqHXnBy/IC+0XMCNxrnbOj3LSW+kK
	 8MpGfW1PChtTNwLNxegJyYVO9FhAr9xY760j1b4208HYQV/AHXuGM7svax20T216Nt
	 yy+A9mwo78s4oRgyRm6/2KOm33Stt2yPKzaPaUbLg2SHvo4kV0LC0EbOtocPId9+X5
	 M4rWd6bTLJaYg==
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Subject: Re: [PATCH v3 2/8] liveupdate: expose incoming session state in
 sysfs
From: Pasha Tatashin <tatashin@kernel.org>
To: Chris Down <chris@chrisdown.name>
Cc: Pasha Tatashin <tatashin@kernel.org>, Mike Rapoport <rppt@kernel.org>, 
 Pratyush Yadav <pratyush@kernel.org>, Alexander Graf <graf@amazon.com>, 
 Baoquan He <baoquan.he@linux.dev>, Jonathan Corbet <corbet@lwn.net>, 
 Shuah Khan <skhan@linuxfoundation.org>, liveupdate@lists.linux.dev, 
 linux-mm@kvack.org, linux-kernel@vger.kernel.org, linux-doc@vger.kernel.org, 
 linux-kselftest@vger.kernel.org, kernel-team@meta.com, 
 Breno Leitao <leitao@debian.org>, sashiko-bot@kernel.org
In-Reply-To: <5f91ff4300bb8c7edacabcd5e19ae727aef5896f.1797802756.git.chris@chrisdown.name>
References: <cover.1797802756.git.chris@chrisdown.name>
 <5f91ff4300bb8c7edacabcd5e19ae727aef5896f.1797802756.git.chris@chrisdown.name>
Date: Mon, 21 Dec 2026 16:35:44 -0500
Message-Id: <179788894483.2551658.2804947506470647308.b4-review@b4>
X-Mailer: b4 0.17-dev
X-Developer-Signature: v=1; a=openpgp-sha256; l=9239; i=tatashin@kernel.org;
 h=from:subject:message-id; bh=yZ9sFgkTmSgGOk6X4DGMHxmRIsPXZ560fclYdvEvgWU=;
 b=owEBbQKS/ZANAwAKAbt3KEzbc3reAcsmYgBrKZuzClH0g5ywSOoeqcURouuzD1hr1yerJxJPL
 I8xDPWcpNWJAjMEAAEKAB0WIQRBMaqT7LRvGvB/NmK7dyhM23N63gUCaymbswAKCRC7dyhM23N6
 3mniEAC4EcG8SN6H4hXDjfe9yjoa2LXjgow6xEKNxKHvUq4gBAr+jTYls12HnNaze+FKARODfDP
 xLhpxVGQ/O3GysnQAVvujkMFS9aAg2IoRsDxNoszaA1yO5lyEYhn37WvJosLcqgYrNLiOUKtE98
 ADFA65JuifkKF/9XYOb2DwcteWmtnxgcKmjsv7VcFoog91OSsS+HcFyxzf1HvB72YJVbr8S32GX
 J2/FX74N7IRmtvY4HgkOhigLiSuTe3KF5Z8HJfYUdWcldoBDi9rMx4slZSvAnKmp2udFuu+TJQW
 SzVnVrmCsOwMYcOsGHvLnaB3Dh58vDVHcBVjcmlbL4ncN5Sp20Lb1ZctMwkeL2AMzcuxEDEzvjb
 W3gdcuS09U/CfT1doneBO5ricGhSxs0iZyjfZz9X0dOLY7o8hs7Os46Rn/9N3FZiiMelSPMM7MZ
 lwG191m6YbwdTo4WjWHA4VjwHXiw6abJUX5afjcisvVHOIR7K2l0mCSGVqQ/STnTZWI0yX9hQOP
 44Pxp6FD3pVI+zlo4u+/vQaYcMxS6hVjzmXKoXa8Kmh+0mpx5r9HnaKAwXlaJOQnXgaEdSzFfYS
 pph9JDdEjR8Mx9gcGaN2RIma8oh07o6kzh6/REGnBFnE3MAHdZO/Jbot0VuGu5AbWNCeb+iksx7
 FJljtC5Xl2rrV1Q==
X-Developer-Key: i=tatashin@kernel.org; a=openpgp;
 fpr=CAAAB722DD22A081F0D49F35633A6A993D43B569
X-Rspamd-Server: rspam12
X-Rspamd-Queue-Id: B1D1B18000D
X-Rspam-User:
X-Stat-Signature: 3ojw7dmiigeg64cmqjy73kxo679fqm3h
X-Spam-Status: No, score=-25.4 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,
	MENTIONS_GIT_HOSTING,SPF_HELO_PASS,SPF_PASS,USER_AGENT_GIT
	autolearn=ham autolearn_force=no version=4.0.1
X-HE-Tag: 1797888953-105449
X-HE-Meta: U2FsdGVkX1+7EtK5NPHWFEa1bODjfr6MAdBj76g15Q4dMv6tOrFU6HdeMtRLywFI+UM1rvN6VMLQcf384fHvBN8IEo3qcaU0PoYRpeclGADqctNxiAtg8eKB3FA67WNP0XgA9aSJmDFf0SBxZrnlOcEyt9kaMgsN4pqFPsaBX3+zCNdVp22035cueYY0g9z4VLkREcwcOfOG+at7+7dUn0KSjaVZVKQ4dSZ17gsjYTvEFNZrLR+uXf+pv2mCPziikerInWc+T7N8WsW0AYtqKE3d3LebFLW7KwKkpJvI8kd4/0lmh4ldZ44U4ditY7AwJevEXVpWKpZk8nXC4R7lQUiqiEsY/HkesM2DppFKVkAnXuWegJVsWrl1pro8eWWg4aio4OU0ygnoHAjaPzl6jEAnzy6OwWNqsN9ED27rUEizIZJh/YJCXsufVEqW0PBxGk3mKfM2mwSuvl1gMokLUpPBYeh9lAwyP6y0WtWDZLRHuB7oXW/iHfd8nuLG/PbwsiADmkQ0szXpxSnhafyNx3DUeyag5avnhdcwPnkzADtU2SS6rtkpPTRfGypbI0bXBXftgSXDKrpcQxUmHcCxL/10zhsghHGGR1kLaT5NNzinyDXIIli8NP7pxBQ1CTIaXwLcUBvqWK6jQW8+UiRgSedxv8aOkoyEg2X07+1ARHTSCghajcbuChOMezzJ82syHijyt7G8CVXYF0J1AVaw4L5oapFW7bCbudbB/qUpkk7+zvNXPMcVzQyJc2/3P32TGtE00/EaHHSdFfW6RMMINre79aZV3LKaryLwGZPdpy44cfBeVck08vXKEbncLLDx5piFsCvJICGHckPk8vIB0dANw/TbK/f+7qWja6LtFUDQo5BUn1gJVufnQbHRQZ7oNFNHhMKU+Xqu1FuwzAbJ8cVy/2q/uJzeUkORT+DVq6eCu3p0vECNErXZrtQMmJaC5ZjmIo9XznZxIxGN27H
 PUvDrKcu
 yN2/M1EUxZOV5mg245TxOpwJ2nC0tw7BpN+yLopNJojT1HNkkN3JsndxYiw1XxZeFaHSuopeKEdFoeIbf3ELr9z82u5dn80TaGfT8TyyTEmwBCWEzyD8ySMuiE/iC216vq7R85ODWnsUBpz1pe5kVRqIesO2mDrz1dkfQT0LWZ4S6xNgU/oGZiUvG67e/Uq+rw6jL0/6QHXUq+mPeM0ZDrQ9vcLDwnc4lrmjmvDGlHyTRNJ0m6zeR6NE7VJJEuvCi7ziWf7iitRv1gB2Pa/F4AYKyskfXdva2JRa93XTy7+RLHDNdrK+C88I4r+KuszAMgrBBSikRWaHQqtTxlO5MwNGnZGy2MdUjtkElAi1TNwjv1qytqgqoidvuLN9glf8L1f1FX0tDTlFXMeTdcuPElQlR+uNAWD6w7VERMGX/jeh66uKBgxZzSHy3BpA0aGFf1eveOsl1jccHd4F5AzlMMftyNWhbq29gWVa8Uzy9AquizJKAXIbc9N8h6QVEG4by9QGdDVS/VDDcfAAR0Ono3GpNIQ==
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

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
> ---
>  .../ABI/testing/sysfs-kernel-liveupdate       | 22 ++++++
>  MAINTAINERS                                   |  1 +
>  kernel/liveupdate/Makefile                    |  3 +-
>  kernel/liveupdate/luo_core.c                  |  2 +
>  kernel/liveupdate/luo_internal.h              | 24 +++++++
>  kernel/liveupdate/luo_session.c               |  3 +
>  kernel/liveupdate/luo_sysfs.c                 | 69 +++++++++++++++++++
>  7 files changed, 123 insertions(+), 1 deletion(-)
>  create mode 100644 Documentation/ABI/testing/sysfs-kernel-liveupdate
>  create mode 100644 kernel/liveupdate/luo_sysfs.c
>
> diff --git a/Documentation/ABI/testing/sysfs-kernel-liveupdate b/Documentation/ABI/testing/sysfs-kernel-liveupdate
> new file mode 100644
> index 000000000000..928459c95d81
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
> +		"none"          No sessions were handed over.
> +		"pending"       Deserialization has not finished. It
> +		                starts on the first open of /dev/liveupdate.
> +		"deserialized"  The sessions can be retrieved.
> +		"failed"        Deserialization failed. Opening
> +		                /dev/liveupdate returns -EIO.

I think you want to make this a list to avoid thehtmldocs indentation errors:

        Status of incoming LUO sessions:

        - "none": No sessions were handed over.
        - "pending": Deserialization has not finished. It starts on
          the first open of /dev/liveupdate.
        - "deserialized": The sessions can be retrieved.
        - "failed": Deserialization failed. Opening /dev/liveupdate
          returns -EIO.

Same in patch 5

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
> index b73e19587f7f..1db58ff72bfb 100644
> --- a/kernel/liveupdate/Makefile
> +++ b/kernel/liveupdate/Makefile
> @@ -12,6 +12,7 @@ luo-y :=								\
>  		luo_core.o						\
>  		luo_file.o						\
>  		luo_flb.o						\
> -		luo_session.o
> +		luo_session.o						\
> +		luo_sysfs.o

CONFIG_LIVEUPDATE does not depend on or select CONFIG_SYSFS (and let's 
keep it this way). So, let's gate this with CONFIG_SYSFS

  luo-$(CONFIG_SYSFS) += luo_sysfs.o

matches kho_debugfs.o.

Same for kho_sysfs.o in patch 5.

>  
>  obj-$(CONFIG_LIVEUPDATE)		+= luo.o
> diff --git a/kernel/liveupdate/luo_core.c b/kernel/liveupdate/luo_core.c
> index 34422b81beaf..3519ee3fa201 100644
> --- a/kernel/liveupdate/luo_core.c
> +++ b/kernel/liveupdate/luo_core.c
> @@ -75,6 +75,8 @@ static struct {
>   */
>  DECLARE_RWSEM(luo_register_rwlock);
>  
> +struct luo_incoming_stats luo_incoming_stats;
> +
>  static int __init early_liveupdate_param(char *buf)
>  {
>  	return kstrtobool(buf, &luo_global.enabled);
> diff --git a/kernel/liveupdate/luo_internal.h b/kernel/liveupdate/luo_internal.h
> index 6c034be2d390..964261c55975 100644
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
> + * struct luo_incoming_stats - Incoming session state
> + * @state: Deserialization state.
> + */
> +struct luo_incoming_stats {
> +	enum luo_incoming_state state;
> +};
> +
> +extern struct luo_incoming_stats luo_incoming_stats;
> +
>  static inline struct liveupdate_session *luo_session_from_file_set(struct luo_file_set *file_set)
>  {
>  	struct luo_session *session;
> diff --git a/kernel/liveupdate/luo_session.c b/kernel/liveupdate/luo_session.c
> index 6ea2d3d36f70..382177c1bc04 100644
> --- a/kernel/liveupdate/luo_session.c
> +++ b/kernel/liveupdate/luo_session.c
> @@ -547,6 +547,7 @@ int __init luo_session_setup_incoming(u64 sessions_pa)
>  		return err;
>  
>  	sh->active = true;
> +	luo_incoming_stats.state = LUO_INCOMING_PENDING;
>  	return 0;
>  }
>  
> @@ -624,12 +625,14 @@ int luo_session_deserialize(void)
>  	}
>  
>  	kho_block_set_destroy(&sh->block_set);
> +	WRITE_ONCE(luo_incoming_stats.state, LUO_INCOMING_DESERIALIZED);
>  
>  	return 0;
>  
>  save_err:
>  	kho_block_set_destroy(&sh->block_set);
>  	saved_err = err;
> +	WRITE_ONCE(luo_incoming_stats.state, LUO_INCOMING_FAILED);
>  	return err;
>  }
>  
> diff --git a/kernel/liveupdate/luo_sysfs.c b/kernel/liveupdate/luo_sysfs.c
> new file mode 100644
> index 000000000000..7774e46de79d
> --- /dev/null
> +++ b/kernel/liveupdate/luo_sysfs.c
> @@ -0,0 +1,69 @@
> +// SPDX-License-Identifier: GPL-2.0-only
> +
> +#include <linux/init.h>
> +#include <linux/kobject.h>
> +#include <linux/liveupdate.h>
> +#include <linux/sysfs.h>
> +#include "luo_internal.h"

Nit: please also include <linux/errno.h> for -ENOMEM instead of relying
on transitive includes.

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
> +	enum luo_incoming_state state = READ_ONCE(luo_incoming_stats.state);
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
> +static int __init luo_sysfs_init(void)
> +{
> +	struct kobject *luo_kobj, *incoming_kobj;
> +	int err;
> +
> +	if (!liveupdate_enabled())
> +		return 0;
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
> +late_initcall(luo_sysfs_init);

Let's call this directly from luo_late_startup() instead of relying on
the implicit ordering of late_initcalls for these functions. We do not
know which one is called first.

-- 
Pasha


