Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 1508D606A336
	for <linux-mm@archiver.kernel.org>; Sun, 20 Dec 2026 21:41:40 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=chrisdown.name header.i=@chrisdown.name header.a=rsa-sha256 header.s=google header.b=jtqcYaH6
Received: by kanga.kvack.org (Postfix)
	id 130D36B05B3; Sun, 20 Dec 2026 16:41:30 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 0947C6B05B4; Sun, 20 Dec 2026 16:41:30 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id EEB436B05B5; Sun, 20 Dec 2026 16:41:29 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0015.hostedemail.com [216.40.44.15])
	by kanga.kvack.org (Postfix) with ESMTP id 7894D6B05B3
	for <linux-mm@kvack.org>; Sun, 20 Dec 2026 16:41:29 -0500 (EST)
Received: from smtpin19.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay02.hostedemail.com (Postfix) with ESMTP id DABCA121235
	for <linux-mm@kvack.org>; Sun, 20 Dec 2026 21:41:28 +0000 (UTC)
X-FDA: 85565683056.19.24EA840
Received: from mail-wr1-f43.google.com (mail-wr1-f43.google.com [209.85.221.43])
	by imf20.hostedemail.com (Postfix) with ESMTP id F09CA1C0004
	for <linux-mm@kvack.org>; Sun, 20 Dec 2026 21:41:26 +0000 (UTC)
Authentication-Results: imf20.hostedemail.com;
	dkim=pass header.d=chrisdown.name header.s=google header.b=jtqcYaH6;
	spf=pass (imf20.hostedemail.com: domain of chris@chrisdown.name designates 209.85.221.43 as permitted sender) smtp.mailfrom=chris@chrisdown.name;
	dmarc=pass (policy=quarantine) header.from=chrisdown.name
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1797802887;
	b=S4dzaMkBCYNvWtZmENEJe11Y79i++KKRWL6Tg2XMeGjohtBV0bomaRB01BLL2FFTAYdaMl
	UrmbGp72IMN0lZUYULn4rMHQNSP94WI1jUnl9xGv94dFuwnZzMgx4oFvRrMwTXPc/X/TaS
	WfcGdjz4FhUxcWcjN5HXBmjW2jsMmB8=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1797802887;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=WtqbDvMYA1g3T9sohihAvd6KGvHJEfTreRYCVWHJqvs=;
	b=g0j5AnTZfDxS+bsxGN+9jwjAPWvOlJ9XcBAydcg7UBRkX2BSIQ0ppsBqIHGup/NCkMRPW4
	eD7BzR/5SBvv5b0DSUGzV+20SwCqJ9FqbKD7wbtceRK1wzuuD0INKGY/29QNW390LG6+Ug
	H1WauLn+hooGDAn58JmOh61efsOrtlU=
ARC-Authentication-Results: i=1;
	imf20.hostedemail.com;
	dkim=pass header.d=chrisdown.name header.s=google header.b=jtqcYaH6;
	spf=pass (imf20.hostedemail.com: domain of chris@chrisdown.name designates 209.85.221.43 as permitted sender) smtp.mailfrom=chris@chrisdown.name;
	dmarc=pass (policy=quarantine) header.from=chrisdown.name
Received: by mail-wr1-f43.google.com with SMTP id ffacd0b85a97d-4efa6ffc0efso288834f8f.0
        for <linux-mm@kvack.org>; Sun, 20 Dec 2026 13:41:26 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=chrisdown.name; s=google; t=1797802886; x=1798407686; darn=kvack.org;
        h=user-agent:in-reply-to:content-disposition:content-type
         :mime-version:references:message-id:subject:cc:to:from:date:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=WtqbDvMYA1g3T9sohihAvd6KGvHJEfTreRYCVWHJqvs=;
        b=jtqcYaH66mizzzr8hV3DpWl0y3jbaDcm2UWW3OmewcVpP4H4nyUf32n4q5WlvyV1LD
         CBt+L5FQG4irSNPGgH8lg8GyixDS5AVyuhaWm4TvSFztY/hYFq8idrn2KGPxfZux5bdV
         Gy6WBmpCMVt/xybpwrrTkiNX0P5Fu3YmetyEU=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797802886; x=1798407686;
        h=user-agent:in-reply-to:content-disposition:content-type
         :mime-version:references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=WtqbDvMYA1g3T9sohihAvd6KGvHJEfTreRYCVWHJqvs=;
        b=08VbbGEua0iHPg6cGWviBv/iloEP9GnfTBpz3EaFpCAmJrE4M9gaq0KRng/6e7FHtE
         mkaQOOPRti2RYGPEaqEYHcCqKz65nLZpNQV9a6PlJDBKmeI0eYMYvWPGuspouKAju8ix
         2JN/KS9joazS9P8ukvoA2SEoAJVx+dbtAu7MKHQTS63EcwDSPqG/4OJXsJ2S9mzHR7DT
         7fTzVm5UH8+8RujnxUjqqn46ESeflntebuqf9i2MRk+iTCb6kqAJntWjY5+D1F85ZLxF
         sZ8zjgzP0UNCY4iOvmcM+W3rSObbf7Dnho9iLNndkVQhWjoCWGvAjtX6HBkF6QuXfJYp
         RFRw==
X-Forwarded-Encrypted: i=1; AL+hErFN0zPHF3rbpNccNQ+7bA65r/VmQ+dH1S281gl86xqpm5vVvVU6K106nPPKClmDYV/f2CYyJrpLKQ==@kvack.org
X-Gm-Message-State: AB4q+uG6pT4ZSiEET1wyarnqi+VCZ6cbUJgd+dOUWw7zvibjnfyfgQRI
	1F68CQyLNmdOqcWJKIB8WeorbTHazZm65t0ZvuXoI3Unf5JcMLuCoF97Cqd13Y7ND20=
X-Gm-Gg: AZFdTZdgJyuNVo/INcfOUFQMCsdbizYxNFu34Wtg6LfdxLvzznHSoFipvr90UxDvZmc
	FXkZd0hNflC01X+oqvaFUuORoWiuFuCH9ah2+BFculghKJMIASFXrQeC1T4h6TKbd5nhc6jqGel
	vzrS1Kj+F0Im8G0iPz5ud4MRLqzYghrKmdsQeLAz0cmo382OgDWOS5yEfMlVEeCT0fs4IyegWMe
	XHlf2XXwvSDbjxpV7nLum6JHw3wXfyPcT7nSDXPzNmp47Os+bLedASh3qX6036+SuPTHMRqjV2W
	pUcpz230nv47P6yb2l0cc/+rKCt6X5pl6opP6eIR+v1CTLPZhW6bdbYSKGBi2QjjYpLuo0vc8XR
	/ytuy92bRVGdojJQQZDIEdKz7/Sk0pKFfETJwa8OQ9GfVUO0nXsYCMOipxJvK3sTupe4O77nDjx
	tlrq5dqEaj6k6apnGfKUXarwtZHnM0HffAVwYK7xInw3JrH+D5/BDN5g4Drr2eSWmMa2zaWlmfb
	bnuXLsBwt2l7mcFbd5SBW3dJZ58UtlJkENrtglGHOM0SQQLOp66XFQFCe6pRHirWGwv9zmYqK0T
	r1QwwbHBiCgwMCIFIR3pWy8vHMGa0IFljaq8iIZOrvhASjcn7c479heSQ0UwWuF1OnBzreeXq3d
	82ySsxs+vtuqC8ZrLCSv81ZW50AenuGaO63+4JLwdA+t7+/xXpx7Z3BRDbzD0ygoJfIVKxgclbu
	tH11nsAugOht4eBQTBx2u2e/KgMzTqX9ahLViGnmGc4Fh1QrPpB0E+SBZR7HfQEncLVbJ5o/YYC
	9oHCVkUNrMzWnUlPtNqeOxFLVnbW9tITRYr7DPGArthPc/jsLlQnrhPvTAdJyBx
X-Received: by 2002:a05:600c:a00e:b0:4bd:a1a5:4503 with SMTP id 5b1f17b1804b1-4bdb2482340mr89889715e9.0.1797802885666;
        Sun, 20 Dec 2026 13:41:25 -0800 (PST)
Received: from chrisdown.name (82-69-42-66.dsl.in-addr.zen.co.uk. [82.69.42.66])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bdb0d5ec9fsm145499935e9.0.2026.12.20.13.41.23
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 20 Dec 2026 13:41:24 -0800 (PST)
Date: Sun, 20 Dec 2026 13:41:22 -0800
From: Chris Down <chris@chrisdown.name>
To: Pasha Tatashin <tatashin@kernel.org>, Mike Rapoport <rppt@kernel.org>,
	Pratyush Yadav <pratyush@kernel.org>
Cc: Alexander Graf <graf@amazon.com>, Baoquan He <baoquan.he@linux.dev>,
	Jonathan Corbet <corbet@lwn.net>,
	Shuah Khan <skhan@linuxfoundation.org>, liveupdate@lists.linux.dev,
	linux-mm@kvack.org, linux-kernel@vger.kernel.org,
	linux-doc@vger.kernel.org, linux-kselftest@vger.kernel.org,
	kernel-team@meta.com, Breno Leitao <leitao@debian.org>,
	sashiko-bot@kernel.org
Subject: [PATCH v3 3/8] liveupdate: add sysfs counters for incoming sessions
 and files
Message-ID: <cb8c6c559f619b4d30f9588a0a2e09a4738dc7dc.1797802756.git.chris@chrisdown.name>
References: <cover.1797802756.git.chris@chrisdown.name>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <cover.1797802756.git.chris@chrisdown.name>
User-Agent: Mutt/2.5 (7c45efdf) (2026-12-19)
X-Stat-Signature: q3wpqyjapxxfntopf6skqkdnpkjx6oep
X-Rspam-User:
X-Spam-Status: No, score=-17.5 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_SANE_1 autolearn=ham autolearn_force=no
	version=4.0.1
X-Rspamd-Queue-Id: F09CA1C0004
X-Rspamd-Server: rspam01
X-HE-Tag: 1797802886-242382
X-HE-Meta: U2FsdGVkX19jb1fQVc58PfER3eWPvTLyNYpvVo49hIzbtCZokrQUTNLOHOD4d4Sil5Cfu/xLUI0/2SigOkr0vjCBds1hO0T+Uq4Hd6DsdBMlxp6bZRKcBSJIL8QixrHXEaHPqvE7geY6etZ7Z2MybIauDNLXEaQnOYr40OYMvbrrmLTqZYcN0QGfSks3nO3Y4dz205QW1ZebxpGDhkfFE++ET4oAyERGIiQ+tJkGQwkdRWB3KVNkKFF2B0IUfE1anW3//pC1hTaRN356Iq0K1bHUkHnhKNm9J/W924F4gZ5jClUGID0IxixSdTkHZutLEb/KpTVbgPQEQIE/T763Vlm8rK/fu3MZzcYmA2kGHgglb38F3ZJJXFdBGv2NVr0JsfI/ZP5IJbBb3b+aCFO/SGWMg8XcfbkkjYhIYqJEDj4xaRoFXPoXO65Xyd4QcBbE9xEfA/gfZdAsV/kk79+XIRKf6gxWIJmS0IXgC5UqNtwM8LZPFAFO42ttey00YLaUTJihCGSlx2TlNeqxZQTccfEWLv64WljdXwUAU7BAPvUlJeUdVmxZDUBGGfSV6zlHukbJt1bdG10Hzg7uAeNyOnLLiEQj0JZK5PqVaoniU+DJ6N6ODcUQaaUrDx2cJ0zRN0BP6zHHszOkPUKI4nGk5Bvhp9WqwdwlUUGFIZ66q0Po7QJWMQW/dXHlHjhCCAXYdYilJ2+RGdYO0sdVbMxdxdsN/jDMJl0ex7nKmFB+gHa84JLkWsi4cC8kCtXyPDWo5x4o+PMYF1qU8ENZJ+s/VJq6RXz1Cn4vMu9LBoEvAYgCyFm9kvxKDeIYH1u6L5H5wbC661wx0cQ2bSRsjGIdkKyJalGfxBzpaJ/1VIg+BCt4ROUocI+w7ivS0AxznrCkwrJZXjrz1cCXSmHPvCKqFT+1klGfWk/tm8xCmrztYAkLLq2Fw+hzzJsR8gQVq5knu9pDquStxGCxR3N6UHp
 GO20cy1R
 YFElHgrmNSdys65hQId/8Ff3IM/3PFq/c/bMyTVPgx/YNObzw9MZRfcMZgK+ljycurwv5pr2PAkpxJxwm46dRpsNYXixQhD+5RYhvb8GRdRuBdaaG2FV47JzA+ea/27I0CCtaP+K20e/09apzCUTjPrnPwZWXAgkHwiAeZGm5HE/Wmje05mlgCUInV5NUBwGBeWpXQqjx2aK5RuHNx8yLCy0ZPRoE8Yppz0Hbo8mpH9CJDQgiII4zKiZQM4fQJQJhWHc9E1dJKGNTkGK1eDvv0gdl1A5wrNHVDrdwx+5PXGUZLCPh2tu1sTG1Mk3Tecmg5OIad509/n1WEwfvYJBeerByEIeNAN4zhq6LDKn409LcfhwBQUKwHZe4AGfbnCWFsMGYNNk6gCXkbXXJbQsHt2HvxaThKx0RuqEPVh+dB/Hmy4sqgQt0nzfZQntzonF7EIiGuOgb3YkoseMMVwNKgi/OeKxFj8+UVyMUEDeqCFi28Fy9FqCzni8sk/QYW0ZGDCJLb3EpQ1Z06X2qdiayIsoJ30rJcG9Kpvx5m46vrNZVvr+PgAv0z+ZEghReu/abo0E/+4fr06Qwa0KZx5T02ImIhmv4YMfcHC6wgwCCeGxsIDV5M1oafoRev/pCo1Uf1DyNIBi/6ZS1hHTCNGSmdyVVcKylG5a0HiMvw2xHDbNkiS38HXxU8+lF3QXrkf7pvcX20pZd0E1soIw15kI1wlU8prctSy2ZRXsN6hWjPTJA34VW5ID54EaBlFRomfwvN+u1
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Our rollout also needs to stop if a file can't be retrieved, and we want
to track files that userspace never asks for.

Today the process that tries a retrieve sees its error, but a fleet
collector can't see that error or tell whether a session went
unclaimed.

Add counters for the incoming sessions and files to
/sys/kernel/liveupdate/incoming/, with a directory each for sessions and
files, so either can grow more attributes later:

    sessions/count
    files/count
    files/retrieved
    files/failed
    files/dropped

A collector can stop the rollout on files/failed > 0, and track files
that were dropped or are still held. The session owner already knows
which VM or service it belongs to, so there is no need to expose session
names.

Signed-off-by: Chris Down <chris@chrisdown.name>
---
 .../ABI/testing/sysfs-kernel-liveupdate       | 24 +++++++++-
 Documentation/userspace-api/liveupdate.rst    |  7 +++
 kernel/liveupdate/luo_file.c                  | 16 ++++++-
 kernel/liveupdate/luo_internal.h              | 18 +++++++-
 kernel/liveupdate/luo_session.c               |  4 ++
 kernel/liveupdate/luo_sysfs.c                 | 45 +++++++++++++++++++
 6 files changed, 110 insertions(+), 4 deletions(-)

diff --git a/Documentation/ABI/testing/sysfs-kernel-liveupdate b/Documentation/ABI/testing/sysfs-kernel-liveupdate
index 928459c95d81..1f9facc38bd8 100644
--- a/Documentation/ABI/testing/sysfs-kernel-liveupdate
+++ b/Documentation/ABI/testing/sysfs-kernel-liveupdate
@@ -2,7 +2,7 @@ What:		/sys/kernel/liveupdate/incoming/
 Date:		Dec 2026
 Contact:	liveupdate@lists.linux.dev
 Description:
-		Incoming Live Update Orchestrator (LUO) state.
+		Incoming Live Update Orchestrator (LUO) state and counters.
 		Present when live update is enabled. Each attribute is read
 		independently.
 Users:		system monitoring
@@ -20,3 +20,25 @@ Description:	read only
 		"failed"        Deserialization failed. Opening
 		                /dev/liveupdate returns -EIO.
 Users:		system monitoring
+
+What:		/sys/kernel/liveupdate/incoming/sessions/count
+What:		/sys/kernel/liveupdate/incoming/files/count
+Date:		Dec 2026
+Contact:	liveupdate@lists.linux.dev
+Description:	read only
+		Number of sessions deserialized and number of files in
+		those sessions, respectively. Counts can be partial while
+		incoming/state is "pending" or after it changes to "failed".
+Users:		system monitoring
+
+What:		/sys/kernel/liveupdate/incoming/files/retrieved
+What:		/sys/kernel/liveupdate/incoming/files/failed
+What:		/sys/kernel/liveupdate/incoming/files/dropped
+Date:		Dec 2026
+Contact:	liveupdate@lists.linux.dev
+Description:	read only
+		Number of successful retrieves, permanent retrieve failures,
+		and files discarded at session finish without a recorded
+		retrieve outcome, respectively. Retrieves and failures are
+		counted when they occur.
+Users:		system monitoring
diff --git a/Documentation/userspace-api/liveupdate.rst b/Documentation/userspace-api/liveupdate.rst
index cdd74627ab75..d9d7b5f9a39b 100644
--- a/Documentation/userspace-api/liveupdate.rst
+++ b/Documentation/userspace-api/liveupdate.rst
@@ -45,6 +45,13 @@ For details, see:
 - `sd_pid_notify_with_fds(3)
   <https://www.freedesktop.org/software/systemd/man/latest/sd_pid_notify_with_fds.html>`_
 
+Monitoring
+==========
+
+``/sys/kernel/liveupdate/incoming`` allows monitoring of incoming session
+and file retrievals without opening ``/dev/liveupdate``.
+See Documentation/ABI/testing/sysfs-kernel-liveupdate for the sysfs ABI.
+
 See Also
 ========
 
diff --git a/kernel/liveupdate/luo_file.c b/kernel/liveupdate/luo_file.c
index 9bda37b0dc4f..441b1494777a 100644
--- a/kernel/liveupdate/luo_file.c
+++ b/kernel/liveupdate/luo_file.c
@@ -545,6 +545,16 @@ void luo_file_unfreeze(struct luo_file_set *file_set,
 	memset(file_set_ser, 0, sizeof(*file_set_ser));
 }
 
+/* Record the first retrieve result. A negative status is permanent. */
+static void luo_file_set_retrieve_status(struct luo_file *luo_file, int status)
+{
+	luo_file->retrieve_status = status;
+	if (status > 0)
+		atomic_long_inc(&luo_incoming_stats.files.retrieved);
+	else
+		atomic_long_inc(&luo_incoming_stats.files.failed);
+}
+
 /**
  * luo_retrieve_file - Restores a preserved file from a file_set by its token.
  * @file_set: The file_set from which to retrieve the file.
@@ -613,7 +623,7 @@ int luo_retrieve_file(struct luo_file_set *file_set, u64 token,
 	err = luo_file->fh->ops->retrieve(&args);
 	if (err) {
 		/* Keep the error code for later use. */
-		luo_file->retrieve_status = err;
+		luo_file_set_retrieve_status(luo_file, err);
 		return err;
 	}
 
@@ -627,7 +637,7 @@ int luo_retrieve_file(struct luo_file_set *file_set, u64 token,
 			  luo_file->file, GFP_KERNEL));
 
 	*filep = luo_file->file;
-	luo_file->retrieve_status = 1;
+	luo_file_set_retrieve_status(luo_file, 1);
 
 	return 0;
 }
@@ -724,6 +734,8 @@ int luo_file_finish(struct luo_file_set *file_set)
 					   struct luo_file, list);
 
 		luo_file_finish_one(file_set, luo_file);
+		if (!luo_file->retrieve_status)
+			atomic_long_inc(&luo_incoming_stats.files.dropped);
 
 		if (luo_file->file) {
 			xa_erase(&luo_preserved_files,
diff --git a/kernel/liveupdate/luo_internal.h b/kernel/liveupdate/luo_internal.h
index 964261c55975..41bc1a312d8e 100644
--- a/kernel/liveupdate/luo_internal.h
+++ b/kernel/liveupdate/luo_internal.h
@@ -92,11 +92,27 @@ enum luo_incoming_state {
 };
 
 /**
- * struct luo_incoming_stats - Incoming session state
+ * struct luo_incoming_stats - Incoming session state and counters
  * @state: Deserialization state.
+ * @sessions: Session counters.
+ * @sessions.count: Sessions deserialized.
+ * @files: File counters.
+ * @files.count: Files in deserialized sessions.
+ * @files.retrieved: Files retrieved.
+ * @files.failed: Permanent retrieve failures.
+ * @files.dropped: Files discarded without a retrieve outcome.
  */
 struct luo_incoming_stats {
 	enum luo_incoming_state state;
+	struct {
+		atomic_long_t count;
+	} sessions;
+	struct {
+		atomic_long_t count;
+		atomic_long_t retrieved;
+		atomic_long_t failed;
+		atomic_long_t dropped;
+	} files;
 };
 
 extern struct luo_incoming_stats luo_incoming_stats;
diff --git a/kernel/liveupdate/luo_session.c b/kernel/liveupdate/luo_session.c
index 382177c1bc04..fd9cd81f4255 100644
--- a/kernel/liveupdate/luo_session.c
+++ b/kernel/liveupdate/luo_session.c
@@ -582,6 +582,10 @@ static int luo_session_deserialize_one(struct luo_session_header *sh,
 		return err;
 	}
 
+	atomic_long_inc(&luo_incoming_stats.sessions.count);
+	atomic_long_add(session->file_set.count,
+			&luo_incoming_stats.files.count);
+
 	return 0;
 }
 
diff --git a/kernel/liveupdate/luo_sysfs.c b/kernel/liveupdate/luo_sysfs.c
index 7774e46de79d..e64c9993d8cc 100644
--- a/kernel/liveupdate/luo_sysfs.c
+++ b/kernel/liveupdate/luo_sysfs.c
@@ -1,5 +1,6 @@
 // SPDX-License-Identifier: GPL-2.0-only
 
+#include <linux/atomic.h>
 #include <linux/init.h>
 #include <linux/kobject.h>
 #include <linux/liveupdate.h>
@@ -31,8 +32,52 @@ static const struct attribute_group incoming_group = {
 	.attrs	= incoming_attrs,
 };
 
+#define LUO_INCOMING_COUNTER(_dir, _name)				\
+static ssize_t _dir##_##_name##_show(struct kobject *kobj,		\
+				     struct kobj_attribute *attr,	\
+				     char *buf)				\
+{									\
+	long val = atomic_long_read(&luo_incoming_stats._dir._name);	\
+									\
+	return sysfs_emit(buf, "%ld\n", val);				\
+}									\
+static struct kobj_attribute _dir##_##_name##_attr =			\
+	__ATTR(_name, 0444, _dir##_##_name##_show, NULL)
+
+LUO_INCOMING_COUNTER(sessions, count);
+
+static struct attribute *incoming_sessions_attrs[] = {
+	&sessions_count_attr.attr,
+	NULL
+};
+
+static const struct attribute_group incoming_sessions_group = {
+	.name	= "sessions",
+	.attrs	= incoming_sessions_attrs,
+};
+
+LUO_INCOMING_COUNTER(files, count);
+LUO_INCOMING_COUNTER(files, retrieved);
+LUO_INCOMING_COUNTER(files, failed);
+LUO_INCOMING_COUNTER(files, dropped);
+
+static struct attribute *incoming_files_attrs[] = {
+	&files_count_attr.attr,
+	&files_retrieved_attr.attr,
+	&files_failed_attr.attr,
+	&files_dropped_attr.attr,
+	NULL
+};
+
+static const struct attribute_group incoming_files_group = {
+	.name	= "files",
+	.attrs	= incoming_files_attrs,
+};
+
 static const struct attribute_group *incoming_groups[] = {
 	&incoming_group,
+	&incoming_sessions_group,
+	&incoming_files_group,
 	NULL
 };
 
-- 
2.56.1


