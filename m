Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 92DFC606A326
	for <linux-mm@archiver.kernel.org>; Sat, 28 Nov 2026 18:28:10 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=chrisdown.name header.i=@chrisdown.name header.a=rsa-sha256 header.s=google header.b=XgakNRuG
Received: by kanga.kvack.org (Postfix)
	id 56FC16B05BA; Sat, 28 Nov 2026 13:27:49 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 547086B05BB; Sat, 28 Nov 2026 13:27:49 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 40FE66B05BC; Sat, 28 Nov 2026 13:27:49 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0016.hostedemail.com [216.40.44.16])
	by kanga.kvack.org (Postfix) with ESMTP id 8D4FA6B05BA
	for <linux-mm@kvack.org>; Sat, 28 Nov 2026 13:27:48 -0500 (EST)
Received: from smtpin07.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay08.hostedemail.com (Postfix) with ESMTP id F04381405DE
	for <linux-mm@kvack.org>; Sat, 28 Nov 2026 18:27:47 +0000 (UTC)
X-FDA: 85485361374.07.536BB0B
Received: from mail-yw1-f173.google.com (mail-yw1-f173.google.com [209.85.128.173])
	by imf16.hostedemail.com (Postfix) with ESMTP id 1A3ED180003
	for <linux-mm@kvack.org>; Sat, 28 Nov 2026 18:27:45 +0000 (UTC)
Authentication-Results: imf16.hostedemail.com;
	dkim=pass header.d=chrisdown.name header.s=google header.b=XgakNRuG;
	dmarc=pass (policy=quarantine) header.from=chrisdown.name;
	spf=pass (imf16.hostedemail.com: domain of chris@chrisdown.name designates 209.85.128.173 as permitted sender) smtp.mailfrom=chris@chrisdown.name
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1795890466;
	b=0fjoEjK4ngbhXBLymULV0eSxQuB9U9a64Xm78SAq5O64uuHPfi0zT5e11vwa7sw1zu47O0
	99JBAgl91hBIl4kvuHWbhaV19z3TRC6C/AsSHgtLRCyPOR2DD+qhQpxncn3NXbpOVVYFEA
	GnClgTU2rwIpKRztsPyTpiWmp6Hx9lY=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1795890466;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=ji8YvKUnqc3QlN3IMEkRMM13/1cufKSw6J6/E2JLJ8g=;
	b=PRemE5H8HYWrlu09VjGN/hZtviqm7ksGmS6gIYqhYuRn1+hnF3P0v5Y7NXUlTFo2hzxwB6
	R9Tl6C9xXfmljvpI4gobVgw2Fgf19eSW1oP08pNQexAN00vJuBrGnCKzRre0nnUX7LkMeO
	yKfu6q59EsOQUpfw0uA5+IUCb+LNDjA=
ARC-Authentication-Results: i=1;
	imf16.hostedemail.com;
	dkim=pass header.d=chrisdown.name header.s=google header.b=XgakNRuG;
	dmarc=pass (policy=quarantine) header.from=chrisdown.name;
	spf=pass (imf16.hostedemail.com: domain of chris@chrisdown.name designates 209.85.128.173 as permitted sender) smtp.mailfrom=chris@chrisdown.name
Received: by mail-yw1-f173.google.com with SMTP id 00721157ae682-8b3402105b9so63773007b3.0
        for <linux-mm@kvack.org>; Sat, 28 Nov 2026 10:27:45 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=chrisdown.name; s=google; t=1795890465; x=1796495265; darn=kvack.org;
        h=user-agent:content-disposition:content-type:mime-version:cc:to
         :subject:from:references:in-reply-to:message-id:date:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=ji8YvKUnqc3QlN3IMEkRMM13/1cufKSw6J6/E2JLJ8g=;
        b=XgakNRuGCuQVpyzG9zq+Fkq+rDI49oFbAVTApoAW06Sh3f/nFi5k23BqDiKlNe+RWS
         s+bEtl771mMYK+Lv8CjmG/ELAnPZNPdG9qWg67/+v335JipH+j/0RuJNZkNuyOlJ7E/X
         WZyBvE1P0dey0eBwIt9dWyHgs/ZSd6Z6WlYoE=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1795890465; x=1796495265;
        h=user-agent:content-disposition:content-type:mime-version:cc:to
         :subject:from:references:in-reply-to:message-id:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=ji8YvKUnqc3QlN3IMEkRMM13/1cufKSw6J6/E2JLJ8g=;
        b=XLRvj5eFtY9CIVbL4tkPa3BBt/vhrxLn57A1gmj+vT/GPuHgkJG4Z3w/x5flEYzHmN
         zz0Mjd6lO2V0Lt4lSPZdjC+XUxcLEyH8Yw6zjkpAeHrm1dv20KhXqjDr41zOsOW+d1NU
         90dENCJlXeRDrhs4C5MQg7BMFpJC+cKbf63sMjwUu8f0NZ2WxNvhQL+UJsoKhaBowEt1
         d6jM0zyWA2YM2s1CpRLHfA1jLR7BLkc2a+qcVQEDv0i5IA9ljFkOAdI6oEx2KygkuxOl
         x8T8zgfNweHX1EZlD5bfRNeW5Pf+UUkojBGMv8QX48qaJhdZBVjL8Oj0zTyYkca9bT+O
         MNIw==
X-Forwarded-Encrypted: i=1; AL+hErHflw8q1Una2u84g52jzGveFISFE05AOz9vP6M3der+9Vf1rzC6xdqrbbdAxwMxyWSadyKX0DIrTA==@kvack.org
X-Gm-Message-State: APuU4Z/MoRvbjonOUdGXDeSiTXauGxOBqrPw33KmaGphBhEZ3zPHAvxS
	SIHByIiGtQAnH2c1q7hdlcezizi3OE70L82aa/ocgXEdyV5VZXe++wz75RbvzolOVdo=
X-Gm-Gg: AZFdTZeq6/vuHyG+n4aA7qxuoVc0Wyogw1dH/fc+cubqZEjmduT+gZGUN8DS65iDNBc
	eUlK39+1NjuueK6noNtLYJY7PCdWLko/uFJupQ/zE0PtcJq6YUxDScxBhvW3jB78QKQBfb0tQmX
	equm6fvv1ilN84IMD/VYVXLYjpc3SzzylILBgYFuys1kC1my77qLn/ltbzdd3ieYSFZjVFLsMOq
	0DKban35RPE3fpSGl/OTcPCcJ9LVAXMA+c0cDSVjqdogFlcOSY814kzBvEastdeh1MnBMnaQfTZ
	a3/VnCVHt7RuxYvNN6rAufPU+1bztGAJ6/uQoMM3kXXqte+hr6w4jgIKy6BurhTr/kexhYCG6p6
	uoKpJM69I1FZAIbHD8od7Q7X7hpA5gB2aHkWV/2LeVDgq9R1Bv1h8yOhyjVrz8GlfwQ+TYI09nP
	JydIGMtAhn2RMo0NtoNRW1P4obOrkAxZdJFMceG4+tOWalVIzUzl+3LeSMhxW3pWQSKlfIlJtHi
	M12IKl1CvUaM3bo+v3UdN5DuDoRg9lWyZL7JLQjvs8glLAXp7a36Guept0OYZNBrkAa5nmrzhm0
	48fijDIZZgTxL1Xo+/1UOO2Jqw/Pn+cbdYsqxCO/E50sI6zrNY98j8y+t7C3U6+jnWgVDZUd95q
	gu/wbWUshGQIYJX2l8I2QvXI4C73mf8gm2vD636J8ac5kPyh52yieI+2I8dEYOw1D+//Rdk9Ovi
	VbPLMuDWOZM4mHf44B/0xzgJuWRygtndxnrENpCncIMFtZ3pNtzp7gk1kNOS/nJepyGvX7JeN7j
	UCGl7i2f7aCuDDEFe6/gbk=
X-Received: by 2002:a05:690c:f05:b0:8b4:ddd4:d554 with SMTP id 00721157ae682-8b5204c5124mr96724677b3.65.1795890465281;
        Sat, 28 Nov 2026 10:27:45 -0800 (PST)
Received: from [172.20.0.3] (c-73-207-185-9.hsd1.ga.comcast.net. [73.207.185.9])
        by smtp.gmail.com with ESMTPSA id 956f58d0204a3-67e6aeb61d7sm2519488d50.3.2026.11.28.10.27.43
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 28 Nov 2026 10:27:44 -0800 (PST)
Date: Sat, 28 Nov 2026 10:27:42 -0800
Message-ID: <3a8fbe6a8642b038635df1975ec4b77094049d64.1795857773.git.chris@chrisdown.name>
In-Reply-To: <cover.1795857773.git.chris@chrisdown.name>
References: <cover.1795857773.git.chris@chrisdown.name>
From: Chris Down <chris@chrisdown.name>
Subject: [PATCH v2 6/7] liveupdate: Expose the sequence number for consecutive
 live updates
To: Pasha Tatashin <pasha.tatashin@soleen.com>,
    Mike Rapoport <rppt@kernel.org>,
    Pratyush Yadav <pratyush@kernel.org>
Cc: Alexander Graf <graf@amazon.com>,
    Baoquan He <baoquan.he@linux.dev>,
    Jonathan Corbet <corbet@lwn.net>,
    Shuah Khan <skhan@linuxfoundation.org>,
    kexec@lists.infradead.org,
    linux-mm@kvack.org,
    linux-kernel@vger.kernel.org,
    linux-doc@vger.kernel.org,
    linux-kselftest@vger.kernel.org,
    kernel-team@meta.com,
    Breno Leitao <leitao@debian.org>,
    sashiko-bot@kernel.org
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
User-Agent: Mutt/2.4.3 (cc9e3943) (2026-10-09)
X-Rspamd-Server: rspam02
X-Rspamd-Queue-Id: 1A3ED180003
X-Rspam-User:
X-Spam-Status: No, score=-17.3 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_SANE_1 autolearn=unavailable autolearn_force=no
	version=4.0.1
X-Stat-Signature: zxjx9gfdust1xqdenmgbtzhj5cgn9hsx
X-HE-Tag: 1795890465-793050
X-HE-Meta: U2FsdGVkX1/83kO8xTUTW1gTW+LScGpmuOx+jq04okPUZTRdyDygxktbcZ+J7H78JXRIUIr2keWesIz3dcly/i9G8vdpmig9KUacp3moUekoVoKefxgoAx8YR4mWNmlpbC5ZX2s3K47vJmmJ+TsIvPc26dudA0HNVPGHw1wf95ESSHUl78Bv5R/SHwpwTOMeIhfWyXm/JsuzEPdRSCmPC8U915aaUjYB/3WB9hr6Z+hI/GVFALBt0bNuFpGobMHXRXPzhyGgdBmian0ktDW1u57Vfh1R8iz/oqgh98JColy6LGikECxOzhIDeV1B0S2mj49DlO255C9bOaRVf4nnvXsQLlBWfxYC+WiNM776VOCtxv1cyoK0FyH5UbtZEZ67dQXl3B0tH6CL0TAzanigrC2nOyhP3Cl/rVGXpnpTkc27+97a4PP4A9fgr97jTjsHPxxQByW+YUbq/y7m9GWYY8kbqIqlPzi7pNULuNJ+SR5YJvfVmv2frOsd/2XjkFqlirkA2JGRHJXn3dk80hFQ82XLMAaWofg9ozZD5mkBQMxydJ2dp15wdHFMJh4eemGwsZy8ksHYeJ5tZTaRRkbdre0HnlnglsILzEw78MZt1ICZtht+NUgaWlt0A8A+rVk1f1iaZjREUP8cYtwTh5tuDc54gYliReO6JuDeoswiGGpbRC4Ddv1voUCRPh35igsHxAC+mxbXtBICXgXAXNDJm43aSAUbqpWA7vf9pTMDjYa/v4WBzbfkS1VeEV12pvGrn16sbWNEdRXlqDmAiuRuSzMApVA0d/+JHfxHYRavDFYkl7VNE4EDxTNEgdcKReN4PI7XOaiBW9uQLv9Vcx9JJ52cNMJcbmnDnBghDDHe9F4yVQ7erAovW4J49aikWl90fZZxhA2N2q+g1IGCDbT3G6qrCAJn3qnj99m3rLQoFsqGqr42MOHZ/gjA36aez2yOrK0jDunEQgEQMtSbW5x
 CnPxjSrp
 g32nJkRWfTzj26tcRTBqbAZV0GkB/GMElUI6Je/XbC6PYbARqz2xcatSnotnFGtCkBBz3a9kDmY8nTU68xBIq++JCgCZ8W6yhtz11hJZi0Qrn8oJ8MKRc9JAHv18S6aTR7eQ3exYM6UDM3oLrVRM+fLp6hbW/AfU5uwHpnHjBDkXuYyY/C8cx6ID6xvt8regnzGhuN/EnD9QlZT0yxW/X+pMA3tjf4DE5Bu8zYfVf0jz5s8O5laZAAhVSH/1N53XBcePhwhmr8tRSXdko4KRHcjwXj502aWTRVvHslB4rVPAZpAOHzkm34gLldpIDVMnypB5EDJ5uovMkRXtFYS3g1qnFLw9sjbowVuUMUBZc1bmFUzF4Cj7+DUj7dxUcaLKeSKFf+w+k6WxnBVHXsLxu4xL/7i6RmZeoaHDjLoQzsgHU/uIFRqpot9inbvU/afk9FEhSSnmN4vIBD0eQTi4aJjQcSN7q1TxqBmIiGgg/a0pULkpE/h6DGHWsVhgNupK31xndNP3iYmDu2+MhHVpl4L+igOvcw9El8Jrs3JiXc5/Bi9MkkIy7LIZzsqSv/SfD0el6c26RbI4TheTlsC0rGzOv7nvcPRrQYuVQUVCz2+ECrdNlrnFqX97pykFCT1BpdDshQhIsR4g1J4hr0cNTONnpBf6bN9zpIM7YS1e1IOUUtcLlgWbZ7HTwmNqnXNAC0GEOwJePpp40IT8=
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Export LUO's live update sequence number, so that fleet monitoring can
compare hosts on their first live update with hosts that have been
through several.

We want this because some bugs, like memory corruption, may only show up
after several live updates in a row.

Signed-off-by: Chris Down <chris@chrisdown.name>
---
 Documentation/ABI/testing/sysfs-class-misc-liveupdate | 9 +++++++++
 Documentation/userspace-api/liveupdate.rst            | 1 +
 kernel/liveupdate/luo_core.c                          | 8 ++++++++
 3 files changed, 18 insertions(+)

diff --git a/Documentation/ABI/testing/sysfs-class-misc-liveupdate b/Documentation/ABI/testing/sysfs-class-misc-liveupdate
index 8c3814ee3d37..023961a42b29 100644
--- a/Documentation/ABI/testing/sysfs-class-misc-liveupdate
+++ b/Documentation/ABI/testing/sysfs-class-misc-liveupdate
@@ -24,6 +24,15 @@ Description:	read only
 		the underlying KHO handover.
 Users:		system monitoring
 
+What:		/sys/class/misc/liveupdate/incoming/liveupdate_num
+Date:		Nov 2026
+Contact:	kexec@lists.infradead.org
+Description:	read only
+		LUO sequence number passed by the previous kernel. Reads 0
+		if no LUO state was handed over, 1 after the first live
+		update in a sequence, and increments with each update.
+Users:		system monitoring
+
 What:		/sys/class/misc/liveupdate/incoming/sessions
 What:		/sys/class/misc/liveupdate/incoming/files
 Date:		Nov 2026
diff --git a/Documentation/userspace-api/liveupdate.rst b/Documentation/userspace-api/liveupdate.rst
index 39bbb91d0dd4..61c246371200 100644
--- a/Documentation/userspace-api/liveupdate.rst
+++ b/Documentation/userspace-api/liveupdate.rst
@@ -50,6 +50,7 @@ Monitoring
 
 Read ``/sys/class/misc/liveupdate/incoming/`` to monitor incoming
 sessions and file retrievals without opening ``/dev/liveupdate``.
+``liveupdate_num`` gives the LUO sequence number for the current boot.
 See Documentation/ABI/testing/sysfs-class-misc-liveupdate for the sysfs ABI.
 
 See Also
diff --git a/kernel/liveupdate/luo_core.c b/kernel/liveupdate/luo_core.c
index ba174e9aae03..3ca7b3875247 100644
--- a/kernel/liveupdate/luo_core.c
+++ b/kernel/liveupdate/luo_core.c
@@ -441,6 +441,13 @@ static ssize_t state_show(struct device *dev, struct device_attribute *attr,
 }
 static DEVICE_ATTR_RO(state);
 
+static ssize_t liveupdate_num_show(struct device *dev,
+				   struct device_attribute *attr, char *buf)
+{
+	return sysfs_emit(buf, "%llu\n", luo_global.liveupdate_num);
+}
+static DEVICE_ATTR_RO(liveupdate_num);
+
 #define LUO_INCOMING_ATTR_RO(_name)					\
 static ssize_t _name##_show(struct device *dev,				\
 			    struct device_attribute *attr, char *buf)	\
@@ -458,6 +465,7 @@ LUO_INCOMING_ATTR_RO(files_dropped);
 
 static struct attribute *luo_incoming_attrs[] = {
 	&dev_attr_state.attr,
+	&dev_attr_liveupdate_num.attr,
 	&dev_attr_sessions.attr,
 	&dev_attr_files.attr,
 	&dev_attr_files_retrieved.attr,
-- 
2.56.1


