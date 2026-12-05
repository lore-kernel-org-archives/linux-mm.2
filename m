Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 982BE606A680
	for <linux-mm@archiver.kernel.org>; Sat,  5 Dec 2026 16:19:46 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=DK42OTer
Received: by kanga.kvack.org (Postfix)
	id 29B026B05B2; Sat,  5 Dec 2026 11:19:45 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 273A16B05B3; Sat,  5 Dec 2026 11:19:45 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 162736B05B4; Sat,  5 Dec 2026 11:19:45 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0017.hostedemail.com [216.40.44.17])
	by kanga.kvack.org (Postfix) with ESMTP id E4B8D6B05B2
	for <linux-mm@kvack.org>; Sat,  5 Dec 2026 11:19:44 -0500 (EST)
Received: from smtpin27.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay07.hostedemail.com (Postfix) with ESMTP id 4F9621605F1
	for <linux-mm@kvack.org>; Sat,  5 Dec 2026 16:19:44 +0000 (UTC)
X-FDA: 85510440288.27.63186DE
Received: from us-smtp-delivery-124.mimecast.com (us-smtp-delivery-124.mimecast.com [170.10.133.124])
	by imf13.hostedemail.com (Postfix) with ESMTP id 1EF1E20008
	for <linux-mm@kvack.org>; Sat,  5 Dec 2026 16:19:41 +0000 (UTC)
Authentication-Results: imf13.hostedemail.com;
	dkim=pass header.d=redhat.com header.s=mimecast20190719 header.b=DK42OTer;
	spf=pass (imf13.hostedemail.com: domain of oleg@redhat.com designates 170.10.133.124 as permitted sender) smtp.mailfrom=oleg@redhat.com;
	dmarc=pass (policy=quarantine) header.from=redhat.com
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796487582;
	b=QjzUEKzIKCQNtKntqjqbqbUSKnhD5AI3xghXIC2zhGSWvZ+ySQRYneaSCuXPsP3iM/w7Mj
	Ud8GVvoZ3eyd5Bmorj7ueJl+XCMpPmR1liK5CjNFu1WadZlkxp0icDVqlQwNTyfOF17xXO
	GhzAJXvE5wz0+11xReKZRmAk0nAMos8=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796487582;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=Fz19yIORWB+ydtjXeet+VPsWpUVhvm1Vtcf+rqP81bY=;
	b=Pwn0U3osQRfrcTK47b5lEPHlbqC3QnyX3sH3gPlyN/BIEnKqHlxoRS3ITL7L9UdGd8FUkP
	LHSS36IsRd67fGvLfbvPh+P3GjUmuLLIPOxiqmcyPPnZ18OJSE6/TWzafLBfegAClRDW1N
	kR4eS6k/HGXDtKhpSBm2ayHdM0cSrCc=
ARC-Authentication-Results: i=1;
	imf13.hostedemail.com;
	dkim=pass header.d=redhat.com header.s=mimecast20190719 header.b=DK42OTer;
	spf=pass (imf13.hostedemail.com: domain of oleg@redhat.com designates 170.10.133.124 as permitted sender) smtp.mailfrom=oleg@redhat.com;
	dmarc=pass (policy=quarantine) header.from=redhat.com
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
	s=mimecast20190719; t=1796487581;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 in-reply-to:in-reply-to:references:references;
	bh=Fz19yIORWB+ydtjXeet+VPsWpUVhvm1Vtcf+rqP81bY=;
	b=DK42OTer++Cn6eDGPAxUuTUe++7Djey9d3wvs1FU2uqS7oWKhqJr2uSOoKMQ13FYuVLTQu
	qHexBQhqIYF65PznTLCswNILp83QSsqobF+BIE7zemLowGnAHRi+aJw+pRttRDBPCE8T/3
	P5Dbr70fgD/YKwh2Gp1B+C/kjGYCfMI=
X-MC-Rep: binary re single
Received: from mx-prod-mc-08.mail-002.prod.us-west-2.aws.redhat.com
 (ec2-35-165-154-97.us-west-2.compute.amazonaws.com [35.165.154.97]) by
 relay.mimecast.com with ESMTP with STARTTLS (version=TLSv1.3,
 cipher=TLS_AES_256_GCM_SHA384) id us-mta-134-HlNK6Q02MP-GSndVS2_46Q-1; Sat,
 5 Dec 2026 16:19:36 +0000
X-MC-Unique: HlNK6Q02MP-GSndVS2_46Q-1
X-Mimecast-MFC-AGG-ID: HlNK6Q02MP-GSndVS2_46Q_1796487573
Received: from mx-prod-int-10.mail-002.prod.us-west-2.aws.redhat.com (mx-prod-int-10.mail-002.prod.us-west-2.aws.redhat.com [10.30.177.95])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by mx-prod-mc-08.mail-002.prod.us-west-2.aws.redhat.com (Postfix) with ESMTPS id 42CB018002CC;
	Sat,  5 Dec 2026 16:19:32 +0000 (UTC)
Received: from onestero-thinkpadp1gen7.tpbc.csb (headnet04.pony-001.prod.iad2.dc.redhat.com [10.2.32.116])
	by mx-prod-int-10.mail-002.prod.us-west-2.aws.redhat.com (Postfix) with SMTP id D8F25C03;
	Sat,  5 Dec 2026 16:19:22 +0000 (UTC)
Received: by onestero-thinkpadp1gen7.tpbc.csb (nbSMTP-1.00) for uid 13628
	oleg@redhat.com; Sat,  5 Dec 2026 17:19:31 +0100 (CET)
Date: Sat, 5 Dec 2026 17:19:21 +0100
From: Oleg Nesterov <oleg@redhat.com>
To: Chris Mason <mason@kernel.org>,
	Nickolai Zeldovich <nickolai@csail.mit.edu>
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
Subject: Re: [PATCH] change next_thread() to use list_next_entry_circular()
Message-ID: <axQ5ia1fxerhj3Ra@redhat.com>
References: <20261204233428.14861-1-mason@kernel.org>
 <axQ02FJTsnV-P6jA@redhat.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
In-Reply-To: <axQ02FJTsnV-P6jA@redhat.com>
X-Scanned-By: MIMEDefang 3.6 on 10.30.177.95
X-Mimecast-MFC-PROC-ID: 71lcwQ1qetRF0NlWbsJWwh2FWD1VfWcSsHNgiU4K0JY_1796487573
X-Mimecast-Originator: redhat.com
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
X-Stat-Signature: jfnd6twdejcmtc8iodmmwe7ywos9rgah
X-Rspam-User:
X-Rspamd-Queue-Id: 1EF1E20008
X-Rspamd-Server: rspam09
X-Spam-Status: No, score=-6.1 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS autolearn=no
	autolearn_force=no version=4.0.1
X-HE-Tag: 1796487581-257725
X-HE-Meta: U2FsdGVkX1+WUH2DhXIKWYAacJ+DIDS9cWcPHqe0KUOMJjMN0aRmgJWoKhchCySSA/9nrU1HTSbVpBoaM2UT3LoU/dOhHnzVSj/l0mQh8AEpXzCOcVpkzVXhTzy4bEyorBX2g23e7363f7gX1QZde/C+xVXnzyBcrD2kPxkdg9M4RblwkY24FdG5SlzBEdjD0INNkmfjcedIXOz5H6Zfnj4/+DmU2BhW0VRxH1ddEOJgcwuvX37JL+2/NJ8gm8fTZaHdMfGEd1xhQSjgYsSwQqFCGKosuVuen7ykgRT6vqHIdsGJESjRLtHyKQkVBqj8LWPJekGN7Ynjsxfa48h85UsuyXddhdMTsLY4Yw1oqklEc7DPcr0OBglW2FM+93DgKl4N+MRHCZnF9eBSUJ8D8HA5OxUP5oKMQkS1uNRSJRwHt3JUqBgI7uYrQHbls5lKFHHbGhCeYDoQR/o+LJamDq1SjXQrq8EMF2p6gBpFbDgC6NuT/CS1u20ayVDU2sRbV0AucpPLOokF1BWqN1wFVsg1ghv5QgzKl03pe0Aa3f5Fgx1BvKZHuOhxKalubyc4GpL9ZMVvuNfJDW3/vyYb6yYDrp7wI6x4dE6xVnwG48LRkQCx2a94OHTm2Kwp42i1hSb5WvhPyHVJAtRbddr/Uexv4/ZKu6avk1BTk4CRYFMB/OctAoPj0GAxdStoBk1usEA91y63+aelKDQBR8S0BlqgWphkR96/KSWz3gxr05YiocfZHMnHEFh9zijIoL6w35gxR7cbVaGpwQV0lFK+HNtdlOCe213vhPkjRmVWykptYzBuALxHsHMgEPW7n4AhFHbOpIYVbmGDeKObZdZJBHUT4bXCtzzV5EPQCv4pyjNknXFRJzpv72O//+sw4JcmZmO9D1txgmo0a8znU16cQ0FCxqYGmTwnGP5KdwKIQmt4ztIP2/57S5gFapDOIiT8AdIe+v1GPxk4plv+ZTM
 RGQaU2a8
 hjouVp7o77M/iGwG14BudGmCxvJmgxh/aEwzQhLcHZlTF8psXfd/jELAgUupCwPXFmpAN8dWdOTMP3UIL/c3ZHPmnSalpxkZOpkbdSo6B/fyR9UjneOq6+0MoeaCetHSUrD4CH94cYvmI/cAb15T1s1ZJJOCNXeqK0L+IPcsAC8VApKhF5UPEUf9uRGWm59LlUjoTbhyTIN09aBVMeImKdowXkIAhgm+J5aCSSAt/+COHqHp2dYrxHK19SznGZXbklV0vyQpGPBWWNkYzcWW8W1nLACK+TuMk01LrdKQCL6vUt59PqoBkAQRKLFI6U/HwMXJcfGvb3hcsbb+q+xUgP2sJeY6+WnHv5wR0FPe+Kmxi12HjtOgPsN0cieD8ZmYOL7xPLzakyHPMv0C9zXHeiAPh3vH0U6o6yYWYOMbFWdNo6+y7ogskvn4lNGOEdd8RMX7q5RtpEH5HiWODVRH7k9ly60ZCQlojQxuEsNksLLluldXpHW4C69XjB09t17DD7f7ml4CqlXI2McdhLehl1znQ3+USOWuMEpRZLTWR1PFuideFcxi43JzyATg2fRlz54FkIftREjoITYLCjQMZYaCd1ByDVipfnIkBPH4II8ulq7t+q5rKbO153iDS9LYkbY54EPiJaBLRL2TippMHt+IlWwIU4xSjTpec5xoQhaBFpJ56kdAkbQU/ndHt4bATBt3aKcrI1g124zHZpIPGagUVcQ==
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 12/05, Oleg Nesterov wrote:
>
> Not for inclusion yet. I need to recheck and write a better changelog.
> Plus see TODO below. Just to get a review from sashiko at least ;)
>
> The only problem is that list_next_entry_circular() expects
> signal->thread_head to be not empty, and as Nickolai Zeldovich
> pointed out this is not necessarily true in cgroup code if "leader"
> was already reaped. So change cgroup.c to use for_each_thread().
>
> TODO: we actually need an list_next_entry_circular_rcu() which we
> don't have yet.

OK, sashiko rightly complains that "replacing __next_thread() with
list_next_entry_circular() break RCU-only traversal", see
https://sashiko.dev/#/patchset/axQ02FJTsnV-P6jA%40redhat.com

But this is exactly what I tried to say in "TODO". I'll send V2
when I have time.

Oleg.


