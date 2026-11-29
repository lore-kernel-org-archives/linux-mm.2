Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 77B36606A323
	for <linux-mm@archiver.kernel.org>; Sun, 29 Nov 2026 05:51:48 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=chrisdown.name header.i=@chrisdown.name header.a=rsa-sha256 header.s=google header.b=Tozv7omt
Received: by kanga.kvack.org (Postfix)
	id 929F76B05B2; Sun, 29 Nov 2026 00:51:42 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 901AF6B05B3; Sun, 29 Nov 2026 00:51:42 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 7C9F96B05B4; Sun, 29 Nov 2026 00:51:42 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0017.hostedemail.com [216.40.44.17])
	by kanga.kvack.org (Postfix) with ESMTP id 55D846B05B2
	for <linux-mm@kvack.org>; Sun, 29 Nov 2026 00:51:42 -0500 (EST)
Received: from smtpin11.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay01.hostedemail.com (Postfix) with ESMTP id DD05B1C402A
	for <linux-mm@kvack.org>; Sun, 29 Nov 2026 05:51:41 +0000 (UTC)
X-FDA: 85487084802.11.294257C
Received: from mail-yx1-f52.google.com (mail-yx1-f52.google.com [74.125.224.52])
	by imf25.hostedemail.com (Postfix) with ESMTP id 045B9A0003
	for <linux-mm@kvack.org>; Sun, 29 Nov 2026 05:51:39 +0000 (UTC)
Authentication-Results: imf25.hostedemail.com;
	dkim=pass header.d=chrisdown.name header.s=google header.b=Tozv7omt;
	spf=pass (imf25.hostedemail.com: domain of chris@chrisdown.name designates 74.125.224.52 as permitted sender) smtp.mailfrom=chris@chrisdown.name;
	dmarc=pass (policy=quarantine) header.from=chrisdown.name
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1795931500;
	b=wRew1YnpTHwmY4r9KnDLcP5fwvVuFAW8HDzaA/3b47Nm5JlRlmFI1RbR34AX0G00TGx8w1
	PR3DbW2zLqMYFPfT14I4nPFjQggpPdGAkrTqZNy2AdYcxaDhS3j76xkWPVmqq1ZNi401VQ
	MjNXNrTP2ijk2T3F2ojboaFPAxtN12s=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1795931500;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=pYttxxjl4h5QatlhJLG9A53oG0tSfVreSYSd2jOnaaU=;
	b=ll4JbIi129Yv3b6U0xZC4R9GyecJBUv654vEwaG7Waez0cTuENLRmJgmJDFQVRHEbZpn7t
	b1h/q+2GMjUCxRYd6x7Y1n86qpI/oB3KOvinfxuTDan+nhj8HCMqKTSCoq5/jJ2K0Pv2MN
	Z4xWI+5JWR8Ykb6lcGjk/PMwJdqH0Ws=
ARC-Authentication-Results: i=1;
	imf25.hostedemail.com;
	dkim=pass header.d=chrisdown.name header.s=google header.b=Tozv7omt;
	spf=pass (imf25.hostedemail.com: domain of chris@chrisdown.name designates 74.125.224.52 as permitted sender) smtp.mailfrom=chris@chrisdown.name;
	dmarc=pass (policy=quarantine) header.from=chrisdown.name
Received: by mail-yx1-f52.google.com with SMTP id 956f58d0204a3-67dabd38cdfso9420701d50.2
        for <linux-mm@kvack.org>; Sat, 28 Nov 2026 21:51:39 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=chrisdown.name; s=google; t=1795931499; x=1796536299; darn=kvack.org;
        h=user-agent:content-disposition:content-type:mime-version:cc:to
         :subject:from:references:in-reply-to:message-id:date:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=pYttxxjl4h5QatlhJLG9A53oG0tSfVreSYSd2jOnaaU=;
        b=Tozv7omtIUU8Fb1dsHk5wqtHjrDauOHY5JEUjFwOsjPaDd8YFwWUtwTTASXUjOMT0t
         WKajhicRJGLgAdfN0J/93EOr9VwQ+PuqkKUlGKZtaY1gEpnYC1pOpPblIQC3/lM6LlsJ
         sHz7kj+HHzJS/AmIn4WEn2EbPxHKr53X8/DRY=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1795931499; x=1796536299;
        h=user-agent:content-disposition:content-type:mime-version:cc:to
         :subject:from:references:in-reply-to:message-id:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=pYttxxjl4h5QatlhJLG9A53oG0tSfVreSYSd2jOnaaU=;
        b=i2kbU0evLyW+t3dCwY9K5VIcPNpS/vfqaq59s6lDs1TaKxvOU+Ysa/SEvTA1NuZ8Fu
         pydMK3IexB01Ck+GHR4zbfJagaAihtALE3qT/PikFcX3AL1BD46bWpuUvHN527hTtqUi
         9/A2fFCWyunJX7ZU6eFzawxo09T8U66LQrbETq5B+4fJY4gtj8ug+oGs2+/exx3kqDC+
         5jgMLPE/Bygd0Yok3Ke9vKZwXYffvAKCsQAfFazqoo1IK5TEeMkAc69wYl6jDCqMY3O5
         CnoBa6gKVUFxKmGeRuj++vOT6kKpEjttSMhZO7IgFkMWY8mog1Ccn1m9SlvIA9X1gcdx
         4GCA==
X-Forwarded-Encrypted: i=1; AL+hErGEvfSjdPCFgrwyvzSWkU7BsA1IeY/duphxeIkktZ/Gx3kU3O8S+q+1NGFvsWGWGUyh+0CdHT4crA==@kvack.org
X-Gm-Message-State: APuU4Z/iQkL1ibLwl/f3bGOdoDTALPFiH3cDRB36AjoOFPFuDNQZnqhT
	Gky10zxIy67GawIHIIvzCCr6TFonx/VGMJzuo0BIAH8s8O139xmR281N7SJBb7uzRx8=
X-Gm-Gg: AZFdTZd3oMiFe5UgltgrZV/xP9K2JgVGaYdmSHWYMVrzXYx8tVgqqwe4B2UoSKqmcWp
	m01bqH+Hsk6XEoZUA53eLaPy/D2Cy98gbK9D/IyunmweyZozJwREeuCHXeAff0ArwsrXq9KyvvE
	QFrWe1U4SMfNxmwjQhT1o8jU0O9cCzE6Uwh9+A28V3+vNANs9HNajeq9oBoX0X8yKBhnym6lLmw
	pUu86nuu7VEJeVxpB5eAX5R4ya7PfgWj3R0umszGR2ZYYdkc8zyiOt7mkPfoJ5nxOgLH1ZA1Uax
	yDZgqv3Ki3pyKBCDzDU1W4W1hB9VGLIamZ1s8cgql8o79WlQksuS263xGob4jFkB/To6bjNKNE6
	Es8I5ZUZaapjW5OmHdnC6S1raNS1wuXMi8Hd7SqpBN7HVDr/LmKyxbysJlXr7fq9V9WaL/S8FBA
	OdASicDTQ7BMpaf6o/ILwEY3UAlBlJcAwLXIagatdL5PAT3ijx439n2rWWgqTCGUWTQ1erkP5wy
	Y5Q7Jgf8IJscMQMxe9CooOtnWC6EgD27cvUJhFVQp/CgBogZ1EzIpVBsz1oTfZvH2o+QFYr8SWD
	uyLipz4dKu5IxmD8Dz40f1kqJhBM8y2jds//MCqgl8ihJnx38ZiaC7pFGC1XdpPHxohLc5Kejiq
	rY9lX2EH3nK9EXktbQ5my/wBLpjYLygHhlh+HRDnSvNy1R834uFaPEyHSqWVHCc/Aw+IRL7Q3jq
	FQ54o1exX9dhb0iSEEBnJ9CIg18XEy8rEPUAlK7gWKL07gDAng8yT5dAZWOJYCu+LHZiMG5vHHz
	DS0GAguU6USrao18ML/cBc=
X-Received: by 2002:a05:690c:b11:b0:8b4:c9bc:e129 with SMTP id 00721157ae682-8b5204e7a1cmr141959387b3.49.1795931499239;
        Sat, 28 Nov 2026 21:51:39 -0800 (PST)
Received: from [172.20.0.2] (c-73-207-185-9.hsd1.ga.comcast.net. [73.207.185.9])
        by smtp.gmail.com with ESMTPSA id 00721157ae682-8b5202b085bsm115595577b3.16.2026.11.28.21.51.37
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 28 Nov 2026 21:51:37 -0800 (PST)
Date: Sat, 28 Nov 2026 21:51:36 -0800
Message-ID: <ee6684aab8419d0d4c7484673194b61c05bfd388.1795891579.git.chris@chrisdown.name>
In-Reply-To: <cover.1795891579.git.chris@chrisdown.name>
References: <cover.1795891579.git.chris@chrisdown.name>
From: Chris Down <chris@chrisdown.name>
Subject: [PATCH 2/2] mm/util: drop FOLL_FORCE from get_cmdline()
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
X-Rspam-User:
X-Rspamd-Server: rspam01
X-Rspamd-Queue-Id: 045B9A0003
X-Stat-Signature: ak3sfwt1n9d9mor9grtb6z3u7zzye1jn
X-Spam-Status: No, score=-17.3 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_SANE_1 autolearn=ham autolearn_force=no
	version=4.0.1
X-HE-Tag: 1795931499-862669
X-HE-Meta: U2FsdGVkX19CyW2hJmVSgWCx8ko5acQ3mfDFZ3nInTLk6xD5ficDG0buMJApdtamPHKaW5mCzATeXSGPfgh17CIB0HxnsfxALPsE3rPMOWGV/QV+5z4W2TCLk2DJ4N+cyMqp5LCv7bLYqBOFcuATae1La9/ycz0SRBIby4gu+H2TAJCHYT/JAkELNHL5xyAkh1hyoUVBJUR2iYOHZ1tYGXys0aMwQQj7sKnrAzd1gmkactv5RQ6cPNrPbFJmXC6+LpV6Zvh4Vuc3UJvwcu01faCK/j6TxVaA+d9gkIwU3HCSYBJA56vjTCDLPIwC8iRS7P81ApCZVA8tOUCagJPD6h/TD9YQUYpswOazirpEycJqrFS+fCBWrgBbzmaW/ygLOQQmqxFmFpZVARbEDmoksXK1t3EUBR2B+S2CmYXEvPUDVdpfL4UA8c3rPy4ePd4BTnhxQY+sqoSOEN6RFuXwRMsUVBSLsb3wQvwrGufeiJ1kgW0fbK5Mc4bAfA0t2vmQwzdlT+gPfk0nTIkg5GOlkaUSnodr9XU8OmaMaG8TetqaG7ptL/7/lQncA0o6AtEJ8zaPLqSC6im33QE24P+8G/+HCGoEBuC02UErtu2n8c+WcjCMxoTlE0t9HPuFNdbqCxys1eE4qjCjC3w1xHJ+ilyrdFUsFbBjogDHKHlrHRz2u5CfZ+qWlLAUyZ3U25NhKLe8zl5GEKu7ReN6amFVDy+U4zuOYjlKzw76U4KAJkgU6xkBcSNQF3xtZlkO2TwGcmxTmTuoSXNqk8DRHoI/64CLl3r0kK32WCWhGLctJNXKKdKkG0zabYTW3Y+QBGVp64v+P3rDieiI12rlNE0qmqUNqni6LTJ7qHFlV97F6nuz8tKAGbBqCYljag9g9ftW64dVGj9lPLBY44qVUjXDtCYzvwyES/9C5vPfpQKrmqFkFSCSs03ppuw9MkXop/bPZfVdVuGCQtJBhacI0b5
 6hErV5AZ
 Q+DuxFJFEfKvhFRUSRT7ANLOi6JdSlG9EKwyNRtP2WQso0yhWbLVXzKV/iCamouPjwAUcK0go3zkp3euhgv6r7ZTAvj77PSOvuEuMlrPULavyfwNNPrALIfFTiEc7BZyPlPMTPwHmhyRheBGE41HpKs6juJuRcXE449yd+8jnwsJ25SUrxbZYZw62keAGKAmtRMk3KjZwmJYZqnpXUHKhGI2AnQyWRBmGQIgHhzU78Ffj7dQwacVA3ZFTr4GGpoVOGB0VNGI6AcrAWtALLsBn7aeJ7oJILpKGG0EfD/1b9E6qgkrAzcfVX2KeFRvml7JN0PxLj1mXt0HkdquRKNPYCfZWKikAIrFX4ZsqEXCaHBBMVxVieNC+1K6Hu7/1vW4DH98I2+LHyW7HLd3F+l8Cm3A6FBn6PIIIaVjPaztZ2G3B6NKJLoKEc6tq7F67zIW92rCRWYLFSY+lWOg+ZbmctQTs8+qoYQqs10wOLmMdOpmhx4VXdP0XVAwyh0/t+lWzDWn8dc+Au16pYY8hBH5Yc7YlU0z6ukOW0yvazQruA32+SzyAS2Tdkk5bcoDC0jPJ8qiMRBfQt48pChCeAqxOBKxyCN/yBE4HbHOd2uYgOg6qWhEeujRP6f+4Qa0tRxEqnWVuYmI9FShSzUNbWoH/v4mz90Qzm7IPXmMDDfuyIXM5+UonQEDMuh+/8A==
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

get_cmdline() passes FOLL_FORCE, so it reads a task's arguments even
after the task has made them unreadable with mprotect(PROT_NONE).

It has done that from the start, because access_process_vm() used to
imply force, and commit f307ab6dcea0 ("mm: replace access_process_vm()
write parameter with gup_flags") only made that explicit. Right after
that, commit 272ddc8b3735 ("proc: don't use FOLL_FORCE for reading
cmdline and environment") dropped it again for /proc/pid/cmdline and
/proc/pid/environ, but get_cmdline() was missed.

None of the callers of get_cmdline() are debuggers, and there is no
reason for audit or Yama to see arguments that the task itself can't
read. Let's drop FOLL_FORCE, which leaves get_cmdline() with the same
flags as /proc/pid/cmdline.

Signed-off-by: Chris Down <chris@chrisdown.name>
---
 mm/util.c | 6 ++----
 1 file changed, 2 insertions(+), 4 deletions(-)

diff --git a/mm/util.c b/mm/util.c
index c250aa088046..8073af6708fb 100644
--- a/mm/util.c
+++ b/mm/util.c
@@ -1048,8 +1048,7 @@ int get_cmdline(struct task_struct *task, char *buffer, int buflen)
 	if (len > buflen)
 		len = buflen;
 
-	res = access_process_vm(task, arg_start, buffer, len,
-				FOLL_FORCE | FOLL_ANON);
+	res = access_process_vm(task, arg_start, buffer, len, FOLL_ANON);
 
 	/*
 	 * If the nul at the end of args has been overwritten, then
@@ -1064,8 +1063,7 @@ int get_cmdline(struct task_struct *task, char *buffer, int buflen)
 			if (len > buflen - res)
 				len = buflen - res;
 			res += access_process_vm(task, env_start,
-						 buffer+res, len,
-						 FOLL_FORCE | FOLL_ANON);
+						 buffer + res, len, FOLL_ANON);
 			res = strnlen(buffer, res);
 		}
 	}
-- 
2.56.1


