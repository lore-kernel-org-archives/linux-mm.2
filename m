Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 8247B606A327
	for <linux-mm@archiver.kernel.org>; Sun, 29 Nov 2026 05:51:42 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=chrisdown.name header.i=@chrisdown.name header.a=rsa-sha256 header.s=google header.b=N2bi2pOl
Received: by kanga.kvack.org (Postfix)
	id 902E26B05B1; Sun, 29 Nov 2026 00:51:41 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 88CA36B05B2; Sun, 29 Nov 2026 00:51:41 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 77BAE6B05B3; Sun, 29 Nov 2026 00:51:41 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0016.hostedemail.com [216.40.44.16])
	by kanga.kvack.org (Postfix) with ESMTP id D85716B05B1
	for <linux-mm@kvack.org>; Sun, 29 Nov 2026 00:51:40 -0500 (EST)
Received: from smtpin15.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay08.hostedemail.com (Postfix) with ESMTP id F2C68140254
	for <linux-mm@kvack.org>; Sun, 29 Nov 2026 05:51:39 +0000 (UTC)
X-FDA: 85487084718.15.39E813D
Received: from mail-yx1-f45.google.com (mail-yx1-f45.google.com [74.125.224.45])
	by imf28.hostedemail.com (Postfix) with ESMTP id 0D614C0009
	for <linux-mm@kvack.org>; Sun, 29 Nov 2026 05:51:37 +0000 (UTC)
Authentication-Results: imf28.hostedemail.com;
	dkim=pass header.d=chrisdown.name header.s=google header.b=N2bi2pOl;
	dmarc=pass (policy=quarantine) header.from=chrisdown.name;
	spf=pass (imf28.hostedemail.com: domain of chris@chrisdown.name designates 74.125.224.45 as permitted sender) smtp.mailfrom=chris@chrisdown.name
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1795931498;
	b=XT4YwBb8TSiMuH3PHydk/u7H4Xlr39q4KMrsPWJ1Ahu1aApSv8P3/pcbqBZcOeY0GGyI5S
	6IhUjixbQbmlEtrlE2bgDLp9fBE9R41kNfzkpfds/+eC+WbYXxO6x3kB3NWFWe1PmBWQMh
	bovOOUMJUHzk0mnPGxIbAtLYEYVtibg=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1795931498;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=fDiJt3Qa2qkK9peHAViHxCJNzh/Hj0uhNvgw/EOhWBw=;
	b=hs9eYOXGPbZ17flrwRdYztF/sKsZqY407KzXF9J/Ec/XS4/w1bMLSnGZonvtN+1ccBwc0T
	2odCclHkZyeMyz2vsizCjUrELnbU27FLOU2dPZ5+TpQub4K+grPYUWN0tCvb5TdsKqKHP2
	AiCG4V2tq9Bhm8ye0G13SH3GhYlWE+0=
ARC-Authentication-Results: i=1;
	imf28.hostedemail.com;
	dkim=pass header.d=chrisdown.name header.s=google header.b=N2bi2pOl;
	dmarc=pass (policy=quarantine) header.from=chrisdown.name;
	spf=pass (imf28.hostedemail.com: domain of chris@chrisdown.name designates 74.125.224.45 as permitted sender) smtp.mailfrom=chris@chrisdown.name
Received: by mail-yx1-f45.google.com with SMTP id 956f58d0204a3-67be1e468a8so8933903d50.0
        for <linux-mm@kvack.org>; Sat, 28 Nov 2026 21:51:37 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=chrisdown.name; s=google; t=1795931497; x=1796536297; darn=kvack.org;
        h=user-agent:content-disposition:content-type:mime-version:cc:to
         :subject:from:references:in-reply-to:message-id:date:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=fDiJt3Qa2qkK9peHAViHxCJNzh/Hj0uhNvgw/EOhWBw=;
        b=N2bi2pOl9uhkE+3mB4EtuPgzg/OhAP+AxYyh7PHvWWpSbfO+H9eTeEpzifQrmnmp73
         vLx6eCf1rIAKP8lo1LdrrxZDAvHiG/Qs20DLw5KWw45ctZn0E7p+VcZ1SRJgcWXUxKQL
         0wReQRXGwkwuX8swV/gKVf+Fa85dPpNsw4t4s=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1795931497; x=1796536297;
        h=user-agent:content-disposition:content-type:mime-version:cc:to
         :subject:from:references:in-reply-to:message-id:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=fDiJt3Qa2qkK9peHAViHxCJNzh/Hj0uhNvgw/EOhWBw=;
        b=VbuKAOPC0N6pu9rd1PzP/ouv2v01+orOa6ElEx2BJJ6JzMLQBasSDUXtxBiybIW65U
         4phQ0BIT8rqOrdKrI1VGmwHn3tvGFH/uRq9VbTFgwuMH5w3HejfBAkT3xyj8aBM7/ex/
         NhDSmX8YQ7+F3fJmpMAp4fWXYev+QdO2f8RyjzMpnNGfiLY3HtqonkCI7m3/1OdGNg2u
         IC6wkoxMFmMc+Otyjc1FpOCwkjN79tCwFNgnSWi3uCHXCpWucOSqCMs8np6qn0kIT5MU
         HNdIzsZbr9Yz4X6SdgolaHslGPncRjnFYCj35akzskysw9fQyX/qGdMQgUWODSkPjrTV
         tnSw==
X-Forwarded-Encrypted: i=1; AL+hErEoRCEVlJhVn9M8gUZdyjva9c8+U4XiLmTLUlzuXvo0X9/fhfkZ7hpi/4tXYf5N4it3mThHgRWteA==@kvack.org
X-Gm-Message-State: APuU4Z/VltDD2lXQmhEOIduyO6YW64/hq0C780zJoDBglqqdjHQ/290Q
	W90jXSY1ZXixssxTlPjX9IkLy8IvEzSTKNmk2Wr8rDc48YLVkJXcWBKYL1PiJXg7lME8gFE+cfN
	uJ1u9AQb/d3SfXDJo5g==
X-Gm-Gg: AZFdTZduK8Baz4RCg4eQpLNozhKLh5XQX2Df2Aw8Z9MDpWI7eD8VGc+17EA44ofKRxA
	WaHNMDWKvCBi9Ynk+ucxoN6+DniFlv/p8L3+yIwoLrhFONqnE2fhAD8kN2ztCfQ3+0whBfNTiUk
	LfFeC+b/htL2geU7quGBR1Zn/LcWUcv4whGg+V1RtRQYSxdvt97ejJru4Cl4/SHDJiqKWTy+Q+A
	YdIZgs5PprCqIOyhljDjNE4wu6WxcnZEcu9jDOiYbTf5t87jjfPJDLlgqcYzPcOLnxNvRUvFZ92
	LBEwZY4b7aQvMwPoxdR/smxExItFFwIgbkyDWqoMR+h6fbijaATdrAdCSyS36Vw4bY4Pn4THocy
	MobMRdWBe1MUeHQU0MP+4a9mF7cFEUru9697OrFYiaTpuJllJ0ZNUb1MMYXwSD1mE29kvAkjLA9
	BdFOtA1hQ1iLswVohXzvu4E+fhnst1lZ9DojCOK93RidohQP3TVjKy/si8OdU0UJEAfxRKiRu51
	AFKE1yh68Bl4Mump0lPyHCmuTwIioPQU/wz0w8Arj0E0nhdfVE6OBNdsDZAst5RVgJoRde6TcxA
	aTw5wVfndS6zbJpVN2+rbthvVV0c3g8SEcB9EvoH4XkevpqlaJCSYSRt6QPAEUnC6gsAyDxqY8X
	IlOokwpQazw7AXk1uVdFYblOc6mt0uINCXqptMKyh5rOD5aWLImoqz5ADRoqfUhJQT2EHdMRNln
	HZyGieVkFbejArIyYhP4AfKOaIApteYT3g6qoFh5BdmxCF8hPXjLDan5gEnZ/qaNyALweNMEOVW
	FVgZhj2pDvym+zhh1Kzo/zDGpEREEApKXAj3QspKEJL
X-Received: by 2002:a05:690c:9b01:b0:8b4:e2dc:3f18 with SMTP id 00721157ae682-8b5203294d4mr132989647b3.3.1795931497187;
        Sat, 28 Nov 2026 21:51:37 -0800 (PST)
Received: from [172.20.0.2] (c-73-207-185-9.hsd1.ga.comcast.net. [73.207.185.9])
        by smtp.gmail.com with ESMTPSA id 00721157ae682-8b5202fb0a2sm111392567b3.27.2026.11.28.21.51.34
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 28 Nov 2026 21:51:35 -0800 (PST)
Date: Sat, 28 Nov 2026 21:51:33 -0800
Message-ID: <3b7ddf9df487575f1fafa7c35d8653ba0181329e.1795891579.git.chris@chrisdown.name>
In-Reply-To: <cover.1795891579.git.chris@chrisdown.name>
References: <cover.1795891579.git.chris@chrisdown.name>
From: Chris Down <chris@chrisdown.name>
Subject: [PATCH 1/2] mm/util: don't let get_cmdline() stall on file-backed
 arguments
To: Andrew Morton <akpm@linux-foundation.org>,
    David Hildenbrand <david@kernel.org>
Cc: Lorenzo Stoakes <ljs@kernel.org>,
    "Liam R. Howlett" <liam@infradead.org>,
    Vlastimil Babka <vbabka@kernel.org>,
    Mike Rapoport <rppt@kernel.org>,
    Suren Baghdasaryan <surenb@google.com>,
    Michal Hocko <mhocko@suse.com>,
    linux-mm@kvack.org,
    linux-kernel@vger.kernel.org,
    Chris Mason <mason@kernel.org>,
    Paul Moore <paul@paul-moore.com>,
    Kees Cook <kees@kernel.org>,
    Willy Tarreau <w@1wt.eu>,
    audit@vger.kernel.org
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
User-Agent: Mutt/2.4.3 (cc9e3943) (2026-10-09)
X-Rspamd-Queue-Id: 0D614C0009
X-Stat-Signature: 3hfhbopae6z9scoyrqce6msp1y1qubzi
X-Rspam-User:
X-Spam-Status: No, score=-17.3 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_SANE_1 autolearn=ham autolearn_force=no
	version=4.0.1
X-Rspamd-Server: rspam07
X-HE-Tag: 1795931497-564972
X-HE-Meta: U2FsdGVkX198OiCSvhWYm79xQprHPA1AmgqCu1PrISI6zY+nMNbGh3IpGYwVnLoXPmVfp57ZpYfVQ8WnWUE5UnB6QNiqR5YWaUlr8/7VcJuemu/2r2RUJXM48yvNm86hv4Yqm+xJlyfvT6zG+UmbpO98rnpPOJJTGwEnfJS7Xss1/PhLB+KXxTvH+Da33n0D2/PplHY9sOJJj2J3wwPwMyvntwHsOOrSaWSGlCrtwTSWAH4QdmBQ86AHZjMTLZHVFTB9+WAwh9HrDVgtjzK4a7jf4mmjcj/dCgXI3G2cY9hh1tWS0OL25gOWLRaU9pUm+cyq1PJ5J/v+/mjyEH7Jti66FYuhTqbKqQLYTqkbPFRUzpOeWPmgSJ90N8rxV889bpWI8BSZAgUJnFfXoRg0liqVde8nncQaELIVPj3F9wqQsa70t4HVEgUqIlNQhoLKKO8qBgEJJDrDkXbFhkGDI1scUjxJOkW10V5lPIjT+QyFOBzcX0ovdlS3WI3r297yS8Noz5h4fMtItGIx7OY4aNrKAznKUho4F/B8f/o6gJgdJsAWEgoHmrDaG/aklOnqdFmZU+awuJYffmHPGZVyacUfRG/95v8dO/d21BLYRzO50AgUDIsuqgbORt1ijT1W5OLxc0m98vo8XTvr+uVnGrgHhzOJWAF/ndRjrHGh6Ee0U7ZXXjYCT+oupoHsFFQXpw67WIQuSbcYu46UgGTCzciTqg4Xy7Fn2NsC3veTrk3ESCs1shg9F/1cLNVl/YsVkOtnTajLBfi/RsqKX6Y7qhoW2EEjlQAjCHiCYUKX9SImog7MxR8ktvEzSvnUhXHcPCQvZRyR4aTmDdjwVCabI1mZ/tAU2LMTmkQfJ4DvNYW0WcgtfFyj+2enZ/bp+czJDCGOXVrsj32quXqjkwF3PWWFTJ7RTM9vw41XoCOYcnGQlsBEMJVS9Ol8GqVZC03EGZNAypmE+Uytl5/NHEF
 Tm5I/J0Z
 I96Z5VZr3tdw8B/29T7ujPEWAkwCECtuGIOLlezcHcGJFiGtGL9ew/tblxfAzzLs5s0D5oqI21VvZfykRqxzFziwZQOrCp56JRhzLkKEOtYrEnEMUVlESbnXJxI7jc02bNHHZVM5X9GTqpfY5aycLqcnL7I909ZGlS02b4zfBmEp78mZyttdTMzTEoZ/Y3x6qnySXcYXZtEh1/srYRyIZ8kj7gf2mFsuGcntKhTCYt2E581m/DOTltnALghDntyFZKGJEx8C84YqMdlnE47EMEEYvM2Lov425lrHhkuTyQoaJJT2IvUu5ZQ+8yu7J4KgIi7RozSbCTymaMiOv5Gi3qJiSefZ5f0qpBw4KaLZrR9mulbSB1zdUrR4EilQbZVwuKkIdqhdiVoDVcc1mQG9BJYIIpRnOheCUfcxFknid9TtvDPodx6HCFW0Gf5VJss7sznof3tFnuOi1xI/oOJ/XHfFEdz3N4Fwbq09yLrxEeTIzMs9oPIioAW50ab5yvQKVrVpMyfzaWKbc8fGMTsHEX/FCBhGiMM/1pTQ9zSAb3l+n3iQYXYxKhTul4I+n6SQai2o+B3lvNsGgiR3k6AJpTdENvrxzz1fcPuILDg5MSOtZaBJ6x7uLHPaBxImNeKprzHGKPR4Yd2ynXuPfN7opaGBeIXHZFHZoPgkNDZIZeP4brUky4kKy5YgnNY++Q6P7N/mu23r6HDsOz8WJGSphjJSlcQ==
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

get_cmdline() reads a task's arguments with access_process_vm(), and
in the setproctitle() case reads on into its environment. Since
commit 7f7ccc2ccc2e ("proc: do not access cmdline nor environ from
file-backed areas"), /proc/pid/cmdline and /proc/pid/environ pass
FOLL_ANON so that they only read anonymous memory, but get_cmdline()
was left alone and still faults in whatever is mapped there.

The task decides what is mapped at arg_start. It can mmap() a file
over its arguments, or move arg_start with prctl(PR_SET_MM_MAP), which
needs no capability. If that file is on a FUSE filesystem whose server
the user runs, the read blocks for as long as the server holds back
the reply.

That matters when the reader is somebody else. Yama reads the target's
command line when it reports a denied ptrace attach, and the msm and
etnaviv drivers read the command line of the task whose job hung the
GPU from their hang recovery path, msm with gpu->lock held. So the
task that hung the GPU can also hold up the recovery.

For example, take a FUSE server that waits three seconds before it
answers a read, and an unprivileged task that maps a file from it and
points arg_start there. When another of the user's tasks tries to
attach to it and Yama denies the attach, ptrace() takes the full three
seconds to fail:

    PTRACE_ATTACH returned -1 (Operation not permitted) after 3.002s
    ptrace attach of "FUSEARGS x"[109] was attempted by "/tmp/cmdtest file /tmp/fm/f"[110]

Let's pass FOLL_ANON here too, so that get_cmdline() reads the same
memory as /proc/pid/cmdline. A task whose arguments are not in
anonymous memory gets an empty command line (audit logs
proctitle=(null)), as /proc already shows it. The task decides what
its arguments say anyway, so this doesn't let it hide anything from
audit. With this applied, the attach above fails straight away.

This doesn't help device mappings with a vm_ops->access handler. GUP
already refuses those, and __access_remote_vm() then falls back to
->access whatever the flags. [1] stops that fallback for FOLL_ANON,
and with both applied get_cmdline() no longer reaches device memory
either.

[1]: https://lore.kernel.org/r/20261122-access_shite-v2-1-808d8d2aa700@kernel.org

Fixes: 7f7ccc2ccc2e ("proc: do not access cmdline nor environ from file-backed areas")
Cc: stable@vger.kernel.org
Signed-off-by: Chris Down <chris@chrisdown.name>
---
 mm/util.c | 5 +++--
 1 file changed, 3 insertions(+), 2 deletions(-)

diff --git a/mm/util.c b/mm/util.c
index 338f259b0035..c250aa088046 100644
--- a/mm/util.c
+++ b/mm/util.c
@@ -1048,7 +1048,8 @@ int get_cmdline(struct task_struct *task, char *buffer, int buflen)
 	if (len > buflen)
 		len = buflen;
 
-	res = access_process_vm(task, arg_start, buffer, len, FOLL_FORCE);
+	res = access_process_vm(task, arg_start, buffer, len,
+				FOLL_FORCE | FOLL_ANON);
 
 	/*
 	 * If the nul at the end of args has been overwritten, then
@@ -1064,7 +1065,7 @@ int get_cmdline(struct task_struct *task, char *buffer, int buflen)
 				len = buflen - res;
 			res += access_process_vm(task, env_start,
 						 buffer+res, len,
-						 FOLL_FORCE);
+						 FOLL_FORCE | FOLL_ANON);
 			res = strnlen(buffer, res);
 		}
 	}
-- 
2.56.1


