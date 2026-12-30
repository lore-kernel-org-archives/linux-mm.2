Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id CBBA3606A335
	for <linux-mm@archiver.kernel.org>; Wed, 30 Dec 2026 11:31:32 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=eQAk+eDP
Received: by kanga.kvack.org (Postfix)
	id D910B6B05B4; Wed, 30 Dec 2026 06:31:26 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id D41F16B05B5; Wed, 30 Dec 2026 06:31:26 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id C2FE66B05B6; Wed, 30 Dec 2026 06:31:26 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0016.hostedemail.com [216.40.44.16])
	by kanga.kvack.org (Postfix) with ESMTP id 9CFC16B05B4
	for <linux-mm@kvack.org>; Wed, 30 Dec 2026 06:31:26 -0500 (EST)
Received: from smtpin18.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay06.hostedemail.com (Postfix) with ESMTP id 8DBF4A7B68
	for <linux-mm@kvack.org>; Wed, 30 Dec 2026 11:31:24 +0000 (UTC)
X-FDA: 85600433688.18.1F1B8D2
Received: from mail-wm1-f43.google.com (mail-wm1-f43.google.com [209.85.128.43])
	by imf15.hostedemail.com (Postfix) with ESMTP id B4940A000F
	for <linux-mm@kvack.org>; Wed, 30 Dec 2026 11:31:22 +0000 (UTC)
Authentication-Results: imf15.hostedemail.com;
	dkim=pass header.d=gmail.com header.s=20260707 header.b=eQAk+eDP;
	spf=pass (imf15.hostedemail.com: domain of aloutndoye.an@gmail.com designates 209.85.128.43 as permitted sender) smtp.mailfrom=aloutndoye.an@gmail.com;
	dmarc=pass (policy=none) header.from=gmail.com
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1798630282;
	b=AMXvYgfXbcVkE72bf79+7j/LbioX1Blj6uBRdGdkYfihMmOguN5rbcpvQC4BEgF2PzzPUo
	6+Z5YZoTrZr5QgYO7fKUoRc3TgaH54YvMixUW9awJSfKoY9FpADVnSTDnHWmnTO1Cu8gLh
	nwab+KdlQMME8Hn2XHJCcqyUQzP2rhM=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1798630282;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=9Ds63KjdY4exwvCXxSYI5P0OBOhFUrp1WCYeyz6wk6w=;
	b=VGcJcCxNAzZQXq4WvaOwslon6o3z61yYS8jEi7G4Lr+qc21A/MA6vW8/2k53du2pNaDAre
	2RiXgLPNlh8B1u8TqaXZM5JlHaRhV4yARZBQLpCvgz5SFgNRugYiZgsY1vd8uxFcWVNgub
	9lPrym5T+odSfbc2CnETIL31+8kYjUs=
ARC-Authentication-Results: i=1;
	imf15.hostedemail.com;
	dkim=pass header.d=gmail.com header.s=20260707 header.b=eQAk+eDP;
	spf=pass (imf15.hostedemail.com: domain of aloutndoye.an@gmail.com designates 209.85.128.43 as permitted sender) smtp.mailfrom=aloutndoye.an@gmail.com;
	dmarc=pass (policy=none) header.from=gmail.com
Received: by mail-wm1-f43.google.com with SMTP id 5b1f17b1804b1-4bc37c1b6deso61718495e9.3
        for <linux-mm@kvack.org>; Wed, 30 Dec 2026 03:31:22 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798630281; x=1799235081; darn=kvack.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=9Ds63KjdY4exwvCXxSYI5P0OBOhFUrp1WCYeyz6wk6w=;
        b=eQAk+eDPjnTMw91IXXN6Lgk0XI0xIItC5+eOHyyZScIyg32EU8R0cI4i4LPx6klYmW
         fHkI/q5zPykRMmp5ccSS1c7Rei33gbQ7+z9KCEsIsOiwdtw5IljzPiJX7nrMGWWMTkVb
         JO3uTXAHsm7PwJEfL1VrRajooN0vmBhFJHoZOpF2ML75TODBWGBTwly/ALog/ylpcwWn
         CyHbATtK3+2fad3jENOqlaQbP2+GZMKAiFVrrXqSn1ck4waNkLhh6p4rESWC0n2lZ9rV
         T207nTkSMsHQVZ5jwP62QeyuhMRWH/k8Scax9it6ZGoceldKSQPp5pfOL8vA5xd8Zi/Q
         VnOQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798630281; x=1799235081;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=9Ds63KjdY4exwvCXxSYI5P0OBOhFUrp1WCYeyz6wk6w=;
        b=cqh682VaimuH3FQDYUCyBNcfQuPL2WcxnSNPLrblC5BJ4e6iwOmCLEL196ooAGP4en
         2ANRWtbFkZ5Tf7vhwWV3TLSwTOiPYNOlxw2mgbNNuz/7g0UddnQh9wMpJkPJrKLffC8t
         D7eDz/TB34J6yCwkSZGYJk/W08G/4B0M0IpyOk7I/SGaAlxqMIJxbBu/RdZHk/oltqs5
         kNGb5UsHMv9QVUqI5gcqVrOBo5RuJOdDiJdY/Pg8qVBtpYEszT31Vgqo5pu5hq8kpCkk
         CsJhn/bUD044Yuj1v7eoRNMjzQic5BkSusTHMPwsRCPC8slfN45JzmMJaPGVsUDp2tNh
         2tUg==
X-Forwarded-Encrypted: i=1; AL+hErFrtmyKbvl4gtfXjkUhJwgkeZ1bChakUO5pIhQH6/wg0i9jAAmzUQVPVPVbQwyfPTEePHM9Ie7W5w==@kvack.org
X-Gm-Message-State: AB4q+uEvj2UtPAmsKoykFHeN+D0YEUwgKD+EclCF++ZIc7uubwP8iPzL
	f2Q7zLzsS1tmC2R1VVC3wZPGrTHXXYvY2qrySOIc3Fe/M39JVwHgtqPK
X-Gm-Gg: AZFdTZegubgM8qQdy+emd85FYPoYRqDhLW/3kSYFlG9NxvutMV15Vr3k1ZJbxx36yng
	rLojobIHeAX4iG8tkmqLu4xHmahImOiiSeh3xVG0jUSdPZ3h5WPTEH72VVcpPvP+ZCD382v7d5u
	iCjrSR04u3hpFgoQa+V29Mna210JPtA2WGwT3CbePQ1H551I8h/oAg47heSPyie11kh3aVgW+ZH
	5yZoU5lk11innj/K9WXCRZyJIeVjXuok3Sd7r04sNt7hmg5fINT12u27xIdn6uK/DY5mDZ6yu43
	7FJoOQfa3lj9KG51V2W+Bb3JUaI47WzaNusTp1//BUL+lB6UX9PXR/SZkVWRsC+/W7/WJHO8DZD
	pDxmSW4qXCUx05tZ0XytSYI7KlRkfhWj9icwiyRwWwHY8y/GUhKoXeyg543UVC57jCDYMOu/YNU
	brgOJOyvzA/zj2pMfoe6kDHNqx3uK3ib560dB8DOXWqmZ/jxckDQO2AgDWDAv0EuwfGbQNDWcLc
	wPbNY3zpS4lrtvh7bCuIoef5miy1+m+ymXHpo9JMVFvWgEtbz13nk5bPwIXevgGZk8Ar6nTjZDf
	jUAjRnuqxHKgDeMUdI+MWkAG+BlIW/tZMRLJ2rdXDXunTSDV9bKLFo5GeHDauedeGwS8ws8=
X-Received: by 2002:a05:600c:a316:b0:4bd:828c:22fc with SMTP id 5b1f17b1804b1-4bdcf85c5e6mr288397175e9.3.1798630281059;
        Wed, 30 Dec 2026 03:31:21 -0800 (PST)
Received: from 192.168.1.242 ([41.82.70.235])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bda37132a1sm651746685e9.2.2026.12.30.03.31.19
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Wed, 30 Dec 2026 03:31:20 -0800 (PST)
From: Alassane Ndoye <aloutndoye.an@gmail.com>
To: mhocko@suse.com
Cc: akpm@linux-foundation.org,
	rientjes@google.com,
	shakeel.butt@linux.dev,
	hannes@cmpxchg.org,
	roman.gushchin@linux.dev,
	muchun.song@linux.dev,
	linux-mm@kvack.org,
	cgroups@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: Re: [RFC PATCH] mm, oom: throttle page fault retries after a failed charge
Date: Wed, 30 Dec 2026 11:31:15 +0000
Message-ID: <20261230113115.90043-1-aloutndoye.an@gmail.com>
X-Mailer: git-send-email 2.54.0
In-Reply-To: <azTn6LM9GN9YkXrs@tiehlicka>
References: <azTn6LM9GN9YkXrs@tiehlicka>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Rspamd-Server: rspam12
X-Rspamd-Queue-Id: B4940A000F
X-Rspam-User:
X-Stat-Signature: hhzp5xxioyo6yybpbyqqcnxk43naqbqq
X-Spam-Status: No, score=-6.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_GIT autolearn=no autolearn_force=no version=4.0.1
X-HE-Tag: 1798630282-16715
X-HE-Meta: U2FsdGVkX18JDBMz2oW3JNm8CsAx3sz15jjIwHPGYWlSSHEf12j6j/HejBA+YehHPFzey+Yp7hTl4hGaipHk4GnQ1Lu68PHhr7MF20uDkZcD0TPLy/GXsEQo16FBHDUgKJ0ifxf4Ru/1B2d35vy+UEDDu0BP/x135PIHA6SmlbXjm0IQHn81wxoPPURPxHYJ4h+kM+NHzUJCn1+2D+znk3/i1HqZftE4rDueeRf6VEYWP6mi2Kjxe9u7DDNRzlhvStLddYjVCrhvoFGiBjHq2zW9os68+JJZoFHPg37ba11VypU8P//kWDnXTwh69xGe/Rv0BaM5ZqN51qn4vyHZ/azHFuiZrGHz7gdVrExkld7RObdWtuzzs0X6md7c352IB00/z+Ugtb7mjFL6zqKJeM6I0xQX3rowQK9/dmqSvLTER4SBWSzjvtMG6Ky1GPfF71jX2Rom62PSuhkSyzzK3+Iz2hHJN1UvZzMM4d0ddCqv03tJmYKuF7TLA6Cr+7tEObGNW4E6iWp8VY5zTF3/6a67a/t/6U8N7zUrHeqpJcztkpU8m/oaZOpwg/PNc/Dh5DGtAKmbuh/MIxZADD+/d2XCyP+428c/sYxsrxQyzOBH0MPgmB+8ZHWjdxMHh2+8qm6RxFHVb3blfp6kv5fRGAkXnNaWex/PxkaSLl0lZMoCBSlRMWWFkjMBeS4ByyWA10liMqPrhPu9+nZSK+BR8/jcPSngY8OFo+i8WN9zdj7HnyghH1kVXv2J0wgcFS3VkPn1ag98pey1jrvU53afC64v0g4Qe8k9g0AN9w/xWqKa3gzyOzLjcRRgOf41UVETWasldrM2nmPeU/V/MF4+yWm2xlCoTIJg78uvhA04xlbJp2NHOD0aaAFv35joTVz3wRg5g1eRgVRIqRCqxrePbAPjO1YQuu0J9WxxiJvqYFz0VUcpOmi0JMG1uWgC2KnW3fd2PhKgxzwVqb/RtCP
 7Iw4pX6c
 YID26DcVtbQoyjZlIEqCqByAP6kyISeCAIw2eXX8waRHSowJWeOeh//wRMidVbYbQv5akKfumAiVH+heJUxs9I0pQV0LHWe2jq+nROPbr5ahknEN6Bn9NCC24r5hCoNZQOlKUKHc6wlZNpvbWG5q8Z1jk430iwriW/O1xKiBuKn4wc8eZlDIV5yo/KBjV6VTAPg1asNs7vQ0MB0wv04q30bfVR7V1ilWadTve2Av/WKnIt9yHVueszv53sfDMBI2vBZmF3pt0jGCxr2TtkJb38LyJXgjMn4geiz8wsDrND4yub2aePfurWV6kx5VKswwVRxKJomElN9KkQ1haez2BBWcmFLcGaTi+xYmzMGbetjWULKbbB9/bY7QLiIxaiFMbxTo+c1DuqhTp8m8QACbTlem3VnAIRPcQdx6kxqrSQhVoUBjNNWgY+VWV1c+ZNbu7k+9zVB6sLx2RRW6sQn7uVIegQddClem8GQZdEgnDz2kloM/2JCDfgtkSJBcUe+WiAgqCAJfJflrpxu4xIwtF6B7yTSDJEb6MCI1DO2S4DU3ihUwq/958Ytkh436XXTqQwZeOf0UmdVD8ZkHfIIvDHecT7MrHKKFUAmdPtKetr4wxOClY5oa1cK1r2P/N1RcjIfsv/feEklZa6z31FMhFs7C9Mg==
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Wed 30-12-26 12:15:52, Michal Hocko wrote:
> There is https://lore.kernel.org/all/20261202095450.296675-5-mhocko@kernel.org/
> currently waiting to be merged later this release cycle.

Thanks, I missed that one.

> The real question is whether this represents any
> sensible workload and thus whether this is really worth fixing.

Not that I know of. The Launchpad report is a manual setup. The closest
I found is an old OpenShift bug [1], with conmon and runc both
unkillable in a tiny pod. It was closed as NOTABUG.

The spinning does hurt other cgroups though. Time for a killable task in
a different memcg to hit its 10M limit and get killed (median of 25,
2 CPU arm64 VM):

  no stuck tasks             7.5 ms
  8 stuck tasks             52.2 ms
  8 stuck tasks, patched    10.4 ms

Probably oom_lock contention, I haven't profiled it.

> All that being said I would rather move the sleep to out_of_memory to
> catch all callers.

That would sleep under oom_lock. I gave it a try and the test above goes
to 1107 ms, because OOM handling in every other memcg waits behind the
sleeper. 9bfe5ded054b ("mm, oom: remove sleep from under oom_lock")
removed something similar.

Sleeping in mem_cgroup_out_of_memory() after the unlock avoids that
(8.3 ms), but the caller can still hold other locks, e.g. the inode lock
for a shmem write.

I am also not sure the other callers need it. A tmpfs write() gets
ENOMEM and a read() into an unpopulated buffer gets EFAULT, one oom event
each, and that's it. Only the user #PF keeps retrying. So I would keep
it in pagefault_out_of_memory(), unless I am missing a caller.

> The warning is not particularly useful here. I think we should drop it

I can send a patch for that. It probably makes sense with or without the
sleep?

> As already said I would leave this alone unless this is
> a practical problem to solve.

Fair enough. If the impact on other cgroups doesn't justify it, I'll drop
the throttling and only send the warning removal.

[1] https://bugzilla.redhat.com/show_bug.cgi?id=2002873

Thanks!
Alassane

