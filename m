Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 8A4E9606A31F
	for <linux-mm@archiver.kernel.org>; Sun,  6 Dec 2026 16:28:23 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=NmJMpkF4
Received: by kanga.kvack.org (Postfix)
	id 5D3996B05B1; Sun,  6 Dec 2026 11:28:22 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 583896B05B2; Sun,  6 Dec 2026 11:28:22 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 473C66B05B3; Sun,  6 Dec 2026 11:28:22 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0011.hostedemail.com [216.40.44.11])
	by kanga.kvack.org (Postfix) with ESMTP id C9ED26B05B1
	for <linux-mm@kvack.org>; Sun,  6 Dec 2026 11:28:21 -0500 (EST)
Received: from smtpin28.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay04.hostedemail.com (Postfix) with ESMTP id B9F771A076F
	for <linux-mm@kvack.org>; Sun,  6 Dec 2026 16:28:19 +0000 (UTC)
X-FDA: 85514090718.28.F13DA8E
Received: from us-smtp-delivery-124.mimecast.com (us-smtp-delivery-124.mimecast.com [170.10.133.124])
	by imf14.hostedemail.com (Postfix) with ESMTP id 6B65D100011
	for <linux-mm@kvack.org>; Sun,  6 Dec 2026 16:28:17 +0000 (UTC)
Authentication-Results: imf14.hostedemail.com;
	dkim=pass header.d=redhat.com header.s=mimecast20190719 header.b=NmJMpkF4;
	spf=pass (imf14.hostedemail.com: domain of oleg@redhat.com designates 170.10.133.124 as permitted sender) smtp.mailfrom=oleg@redhat.com;
	dmarc=pass (policy=quarantine) header.from=redhat.com
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796574497;
	b=eu+3pFat1HjpcWMH5AHwQoCl9myeCWRzhABbDundTlNU0nsgCpMOxiOI/AEOnUxgFD0Lp4
	63rUmNMEq+FUR9gkh6hU++r5d0R/rNOWU9fktx+WczTxbjqv+KxlF+AGkWv+WwaA11nrdK
	gW0x3IxYR5PsmpKUtmPdEWxWmPszZg8=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796574497;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=E14CSgIHnZTfN7sY+29e89tBrkJralEXz+XwKpdW5JQ=;
	b=kXscDQFZOTQHKdw3p/1KKIpl8+KJ4W/DXnpfLlpircT5S9dj8F/aLwd5C0ZVW0FHzaFk98
	WsKPnujLvyUoMES9Nhh//aa6oNqBW/LjV4cN7+co+ZUtnrKEeUrJmYZl4r+R+AuCmashUG
	oW6F8Wg7IRIDjETCryygIHWzKeB5XAU=
ARC-Authentication-Results: i=1;
	imf14.hostedemail.com;
	dkim=pass header.d=redhat.com header.s=mimecast20190719 header.b=NmJMpkF4;
	spf=pass (imf14.hostedemail.com: domain of oleg@redhat.com designates 170.10.133.124 as permitted sender) smtp.mailfrom=oleg@redhat.com;
	dmarc=pass (policy=quarantine) header.from=redhat.com
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
	s=mimecast20190719; t=1796574496;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 in-reply-to:in-reply-to:references:references;
	bh=E14CSgIHnZTfN7sY+29e89tBrkJralEXz+XwKpdW5JQ=;
	b=NmJMpkF4HzPjxVDSADfXXEgfwCS6gJ/4PJIMVWGu1EvvhM5E6U/XpJJAdTsud7sPNuYVXj
	1Ak68YA/1kiATIg2/O+c+3OaqQOLxEl0KTEBftefpTYf4mZMs6EDAYk+XImKXZdL+2R8X2
	315qzwFI+GLw2ZV+BE7tgAEOrxeoj1o=
X-MC-Rep: binary re single
Received: from mx-prod-mc-06.mail-002.prod.us-west-2.aws.redhat.com
 (ec2-35-165-154-97.us-west-2.compute.amazonaws.com [35.165.154.97]) by
 relay.mimecast.com with ESMTP with STARTTLS (version=TLSv1.3,
 cipher=TLS_AES_256_GCM_SHA384) id us-mta-492-MGmN5zUrOSappdr-w9eCuA-1; Sun,
 6 Dec 2026 16:28:11 +0000
X-MC-Unique: MGmN5zUrOSappdr-w9eCuA-1
X-Mimecast-MFC-AGG-ID: MGmN5zUrOSappdr-w9eCuA_1796574487
Received: from mx-prod-int-03.mail-002.prod.us-west-2.aws.redhat.com (mx-prod-int-03.mail-002.prod.us-west-2.aws.redhat.com [10.30.177.12])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by mx-prod-mc-06.mail-002.prod.us-west-2.aws.redhat.com (Postfix) with ESMTPS id B54CF180057F;
	Sun,  6 Dec 2026 16:28:05 +0000 (UTC)
Received: from onestero-thinkpadp1gen7.tpbc.csb (headnet03.pony-001.prod.rdu2.dc.redhat.com [10.4.224.30])
	by mx-prod-int-03.mail-002.prod.us-west-2.aws.redhat.com (Postfix) with SMTP id 2FC281955F6D;
	Sun,  6 Dec 2026 16:27:57 +0000 (UTC)
Received: by onestero-thinkpadp1gen7.tpbc.csb (nbSMTP-1.00) for uid 13628
	oleg@redhat.com; Sun,  6 Dec 2026 17:28:05 +0100 (CET)
Date: Sun, 6 Dec 2026 17:27:56 +0100
From: Oleg Nesterov <oleg@redhat.com>
To: Chris Mason <mason@kernel.org>
Cc: brauner@kernel.org, ast@kernel.org, daniel@iogearbox.net,
	andrii@kernel.org, bpf@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Felix Kuehling <Felix.Kuehling@amd.com>,
	amd-gfx@lists.freedesktop.org, akpm@linux-foundation.org,
	peterz@infradead.org, mingo@redhat.com, kees@kernel.org,
	viro@zeniv.linux.org.uk, jack@suse.cz, tj@kernel.org,
	hannes@cmpxchg.org, mkoutny@suse.com, bsingharora@gmail.com,
	eddyz87@gmail.com, memxor@gmail.com, yonghong.song@linux.dev,
	martin.lau@linux.dev, song@kernel.org, jolsa@kernel.org,
	emil@etsalapatis.com, ihor.solodrai@linux.dev,
	sched-ext@lists.linux.dev, cgroups@vger.kernel.org,
	linux-fsdevel@vger.kernel.org, linux-mm@kvack.org
Subject: Re: [PATCH] introduce signal_struct->group_leader
Message-ID: <axWNDGSeGWIQCV9y@redhat.com>
References: <20261204233428.14861-1-mason@kernel.org>
 <axWGOnzsTXMjcyRj@redhat.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
In-Reply-To: <axWGOnzsTXMjcyRj@redhat.com>
X-Scanned-By: MIMEDefang 3.0 on 10.30.177.12
X-Mimecast-MFC-PROC-ID: NHlmAskPfvX2Z4zc6TeVXf24qPBSjxdx1MxfRQf9cxk_1796574487
X-Mimecast-Originator: redhat.com
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
X-Stat-Signature: zku8wnhmh3su73y8d7g5tqr6i86ibpr4
X-Rspam-User:
X-Spam-Status: No, score=-6.1 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS autolearn=no
	autolearn_force=no version=4.0.1
X-Rspamd-Queue-Id: 6B65D100011
X-Rspamd-Server: rspam01
X-HE-Tag: 1796574497-227594
X-HE-Meta: U2FsdGVkX1+xznPUzLsyiDzJO3kSJFbnlNTxwTwFDyJuJNOIhFn9IOycAF9Wj3e+HRexd/Cv8YyDXlH31NJL98haKqHR2RZZOH95MY/YZkdYykBAYUiHm1yhxWkmTO+Oiru98s1Eb7Z7ivwUro4WR1dEjpScmenXaZKhyYqmw6U/8IbhSkieGcKdY4N23MDH6M2PN17EhgCDt8mtTXC5hkLo2wd7lgWFGGh9VEh3HVtCgURC7/ZsmYglL5b8dSPiRbtK6ZIZ6ZeEtXfrRx87ghCW2zsmcwtRapaBfj1134Iyjuj7+w86LAATTtIync87wWLCfL9tvBKfIFAzJPGZx/hwa6AG8X8/s5oGjeppAabLCwPg2G+pe14p4tq9C88gMyc+QRPMdXpNLE/nxyOX0UKtxztNQpcFiNWtHgX8g3GQOzmYgR76VM92zqfWCXQ2WYpf7KlKVWcScSCWayVmu4TtsIpXLWpMb7GnjUwC+eNLlyXl0oQDQQe9lPCFKXlsTORUY0d7KaYtCJaLwDw3YZz6R2khzdkpd3CZwkDTnpWjelDDxsJV2RmoJwry8CLG1FkfIxEcbB5sOhgWQcxcKfsHldV775u04gjyvyI8aKQXaZRV5XelDXeIuzcJocYrunYCPf/yZSxM84qiQGR79/l3GqD4huCoW94ppp5ePYXCpyuign9WgXKPr+ysfve/sr4e3agjqJiebxWKNIEvYVSo8ES4al67JeYdKH4iwr3l2Dsc7hXRfHGf37sM1PcAjCMMztyAoxl/H01YuCprz64ifuDAqTctswEH9lCSw+G4UfqI5kBM9I+UY3g2y2/e5SWIbOw1511AyZ1JxgO8Y2zDQrlfjSAFkszui7ygfumvhG8l+hPtH7W0kUP/vewTvEG+JHWurSj2TLU9Hr5H/LJ0mWR7XKUQpJ+TL4Pb1/HpNtxhA0xBZWxo7RMMb8w+6teFXe0QOwqt5V4dlQB
 Q//nIrmr
 ZjCsZOBkVrOFi0Aqhl9aldLuiQXx5Oz2vrM9rVojHGcEw35bLAFqSVL4Zd6Q1OqmrdiYakCGYayT259R8zaiacEeuiSfT3EqWFEIXzzzwG03u6+t83fcjhbQjbtkb/E0zTWRi8oPUA5NXrfStiNz2t3c6XggpvNPmiYAxQzuUvIdhoyXppLlhjM7QAUDfgX0G64gf5Y8ermwqajcIZCmuTM3IgD+v8o5L564vpJF3Z2YgGgdn2p9LA1voS57xsmyKxvuGCDwZj/W5BcatzZVjKv4xq+YoZZytoNpIqYFA7tt/vkxF7FgUTPu5+tZsx3q0K2FBGsHSXdJ5lW4M10abg0GW79Fu8la3ARZRQLjAvNiGab8HVZlVG+23G9ocdlMLroeuMJ1LRypBfXFPrXTPHIdrYu/ahGFkcvwZHjEXa509rbeoaHt9MICA3YHzY5CW39ElxTnpq3M0cPDxW+d2hNF1sXerX5hYpG8mHW3siQzsRVbtwsuJ6eGlRCOQL53spCLMheJfpLPLju/4FceOi57Mj9h7g+saKjT6U7Ue3PBFiUd0+lsI6XpPDNBQ6lbBROr1FUbKzHDOcalrkrs1Wh+UctkjeVi/GXNYbR+P1H4M2jIMOyDHWRcjc4V/d7Bwlkxs
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 12/06, Oleg Nesterov wrote:
>
> NOTE! the patch moves cgroup_task_free() from __put_task_struct() to
> free_task() to ensure that signal->group_leader still has ->cgroups
> even if it has alredy exited/reaped but there is another reference
> to its sub-thread which keeps ->signal.

Forgot to mention... Of course this (and possibly more similar changes)
needs a separate patch. Again, we should update the current users one by
one; so if/when we change (say) bpf to rely on task_group_leader(), we
should check what else should be deferred to free_task().

And just in case... Granted, I am not sure this can actually work ;)
I sent this "patch" just to explain the approach I have in mind.

Oleg.


