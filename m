Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id A5155606B01C
	for <linux-mm@archiver.kernel.org>; Tue, 29 Dec 2026 16:21:08 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=chrisdown.name header.i=@chrisdown.name header.a=rsa-sha256 header.s=google header.b=AaIIgUp6
Received: by kanga.kvack.org (Postfix)
	id 2FDC26B05B0; Tue, 29 Dec 2026 11:21:07 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 287146B05BC; Tue, 29 Dec 2026 11:21:07 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 1024F6B05BD; Tue, 29 Dec 2026 11:21:07 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0010.hostedemail.com [216.40.44.10])
	by kanga.kvack.org (Postfix) with ESMTP id 6A4176B05B0
	for <linux-mm@kvack.org>; Tue, 29 Dec 2026 11:21:06 -0500 (EST)
Received: from smtpin07.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay10.hostedemail.com (Postfix) with ESMTP id C39CDC0966
	for <linux-mm@kvack.org>; Tue, 29 Dec 2026 16:21:05 +0000 (UTC)
X-FDA: 85597534890.07.E7FE0C9
Received: from mail-wm1-f42.google.com (mail-wm1-f42.google.com [209.85.128.42])
	by imf24.hostedemail.com (Postfix) with ESMTP id D84A9180010
	for <linux-mm@kvack.org>; Tue, 29 Dec 2026 16:21:03 +0000 (UTC)
Authentication-Results: imf24.hostedemail.com;
	dkim=pass header.d=chrisdown.name header.s=google header.b=AaIIgUp6;
	dmarc=pass (policy=quarantine) header.from=chrisdown.name;
	spf=pass (imf24.hostedemail.com: domain of chris@chrisdown.name designates 209.85.128.42 as permitted sender) smtp.mailfrom=chris@chrisdown.name
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1798561264;
	b=rAb0bx0+svyTLKSNhOQ/7P3Gfbaa5sQBTmBqBrj38Way8KQAti2rFyRwbwgEJf+DtY4FOr
	iI5B9nU/4yiguYm1gTN0zDNlmT1ZlX7uLRRkoBe8/yxawk44GyauPx9Klz0LRyEYYLLl3u
	9GYFJZJPI4iFd4jkpxVA902c+hwD80E=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1798561264;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=3jpiZApLuZDJu0jvjwo3cRFGxQEEjS8NKxfN1jRMDO8=;
	b=t1fLGabvKDCSqVrLENbBAH/jYvGEyvFopzqKkx3qAJQzxY28Nl6gZrYL9jUokQ/D8evDvQ
	X6gbzCMLCO5xUbXHPJ/mjDj21Q70RgK9jqi9sHqM1lBXOdMBcDKbe4CCZZS0VFMh2D6187
	ryJh5vhh63rnPrHOul9MOH52ipIW5zQ=
ARC-Authentication-Results: i=1;
	imf24.hostedemail.com;
	dkim=pass header.d=chrisdown.name header.s=google header.b=AaIIgUp6;
	dmarc=pass (policy=quarantine) header.from=chrisdown.name;
	spf=pass (imf24.hostedemail.com: domain of chris@chrisdown.name designates 209.85.128.42 as permitted sender) smtp.mailfrom=chris@chrisdown.name
Received: by mail-wm1-f42.google.com with SMTP id 5b1f17b1804b1-4bd8d604435so57788905e9.3
        for <linux-mm@kvack.org>; Tue, 29 Dec 2026 08:21:03 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=chrisdown.name; s=google; t=1798561262; x=1799166062; darn=kvack.org;
        h=user-agent:in-reply-to:content-disposition:content-type
         :mime-version:references:message-id:subject:cc:to:from:date:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=3jpiZApLuZDJu0jvjwo3cRFGxQEEjS8NKxfN1jRMDO8=;
        b=AaIIgUp6Uz6GpxWUuUd43soVmnKStM8qAk9U8eGVXjRy+Md3CxFqvVQU7o3tT4wB9E
         H/NI4jlMmNO9OuP4CIf+SQEEttvSDZ+wy8HlJt5flcDggDjrg195sXyFMPROfgCy6cGl
         gLBQMTHwuSIjVjL0ll3zLnpezf4hUzyz9vTI8=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798561262; x=1799166062;
        h=user-agent:in-reply-to:content-disposition:content-type
         :mime-version:references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=3jpiZApLuZDJu0jvjwo3cRFGxQEEjS8NKxfN1jRMDO8=;
        b=yERzrkcBW/m+MOiCHqVj0jEMvQb4MmyTlYbhzyDXUZ0nSr/tcGfoaRiGicUFW4LHWq
         l1cPBBHeho/wERFzO+FWiquy8lOcR2fLayPCw2Ikxsh9wOmQFPPF7kLLELhkFUiAOCXs
         3fxMTaJWpq604Asuxcm2nlfdD764MRyqjpdxM3FZoCAKmmwLxOsbjbRoMzF0k5T+BapH
         Jltojg8j/kVuSvYn77aVnRr/HxrZWSyPpqj86UtBDhZtdIOqNLxuVTpM3krasjC2NuLT
         jrAAWkQE9C0BVA47A1RV4gcTRkYG6hXdKYq/0iwqWfUgJc/fyAYJyaPT55ruCMZFQQdK
         O2fg==
X-Forwarded-Encrypted: i=1; AL+hErHeg8TIOVQKYCZrqDGwdIKhk8ZFH07+rx2NHdo2HxgTtiVDVgAaYV3LiCc9LHFteMfAu2ng0Rdzsg==@kvack.org
X-Gm-Message-State: AB4q+uGxieo79XoW65t+1gJMLKKQ6NFWfESIAZ0ZqHBtilM1QpVCDY39
	tvczJFopXTGi80gPSBaK3E4zbrse5T8i9E9z/0NiK8u3ixXkTcV4/ouDEfnCodbqXms=
X-Gm-Gg: AZFdTZe3KCfG1NP5lLUU3xa5XSFFkdGX4k4WXK3tbRvPXcTdkKR9RLJmleeVQcKhr2C
	0DqEz4nw+c/Isso0k5wl/vJqWaczY3ORawB70L+B+JO520Our11HLRB4UlGfv3xjnPTjSs7hdxF
	a9WeMqNwdIZ9O8JCNFCkqcoczu+4W/CH/1JFmC4yA3VO8H88ZQe+9kwt73GtQum/bGMpJ7T/GPh
	I6pEhv7CqeQPIPc2ZCQOLfGOZLD25QfvngcM5Xm5pZcU/oVv4f/BzNDRHqdGZWyy34m4UjsMtgn
	gg81nYLm5dHWR5FHWiTdUGMtm8e6IUDqtbd1bJUBy4NOpOeOYNKXbLhAO52t7pWHLqUCa2+pwi7
	nqwFfdp20NielWeHD44yRBpfFTO1UAnAWCDngt6+xG0u3pulv5dGbLl/hvknyJGJDe1WC1vKVmt
	pwYXmjNNNZ2KCzsSnz4BLtis1MyX4g2Xx8cGM54WU4HG7PxjTrKdvxdbnOrPXBchlMGcj/+DZyg
	fkk7KzRI8OkMInVd62BPE6iwigbDE4tbm1HgJqNyNzMYUqI7lRh7FBAvsNE2Kln59+hSnJt/QOC
	zLZa52tzCKojqsVOaZ8TiysIb20uaZRYEAHbr2mPO7J8t6AdkoCeVvzIJCTFQZ0rG6pP6v5iC8e
	bptlkPAHqGkJyZEGzAPOQmBWYn5Avuh540Rl7IhM4BJqBGPQ0mx1ZCB9zMZhOO7IrkBvRKsMggK
	u5OADAUuNvTR3F2EjOMyAn5cTPdSoWsd2oN0JCnaaz1uSvVBfN/BS6WJiAsGshGJMM6SzOBJee+
	bJIlz6Uo7lw
X-Received: by 2002:a05:600c:470a:b0:4bb:6687:5386 with SMTP id 5b1f17b1804b1-4bdcf8ce2f8mr373949515e9.19.1798561262598;
        Tue, 29 Dec 2026 08:21:02 -0800 (PST)
Received: from chrisdown.name ([2600:1900:0:4a05::c00])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bda46c0163sm541907015e9.3.2026.12.29.08.20.59
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 29 Dec 2026 08:21:02 -0800 (PST)
Date: Tue, 29 Dec 2026 16:20:53 +0000
From: Chris Down <chris@chrisdown.name>
To: Pasha Tatashin <tatashin@kernel.org>, Mike Rapoport <rppt@kernel.org>,
	Pratyush Yadav <pratyush@kernel.org>
Cc: Alexander Graf <graf@amazon.com>, Baoquan He <baoquan.he@linux.dev>,
	Rob Herring <robh@kernel.org>,
	Saravana Kannan <saravanak@kernel.org>,
	Thomas Gleixner <tglx@kernel.org>, Ingo Molnar <mingo@redhat.com>,
	Borislav Petkov <bp@alien8.de>,
	Dave Hansen <dave.hansen@linux.intel.com>,
	"H. Peter Anvin" <hpa@zytor.com>, Jonathan Corbet <corbet@lwn.net>,
	Shuah Khan <skhan@linuxfoundation.org>, x86@kernel.org,
	liveupdate@lists.linux.dev, linux-mm@kvack.org,
	linux-kernel@vger.kernel.org, devicetree@vger.kernel.org,
	linux-doc@vger.kernel.org, linux-kselftest@vger.kernel.org,
	kernel-team@meta.com, Breno Leitao <leitao@debian.org>,
	sashiko-bot@kernel.org
Subject: [PATCH v4 7/8] liveupdate: expose the sequence number for
 consecutive live updates
Message-ID: <2682c6cf962dd8423b5d49d63a38130cebc72f73.1798561164.git.chris@chrisdown.name>
References: <cover.1798561164.git.chris@chrisdown.name>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <cover.1798561164.git.chris@chrisdown.name>
User-Agent: Mutt/2.5 (7c45efdf) (2026-12-19)
X-Rspamd-Server: rspam04
X-Rspam-User:
X-Rspamd-Queue-Id: D84A9180010
X-Stat-Signature: 1t4axdc5qdffd1oec1tqgqes8ptd93tk
X-Spam-Status: No, score=-17.5 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_SANE_1 autolearn=ham autolearn_force=no
	version=4.0.1
X-HE-Tag: 1798561263-690262
X-HE-Meta: U2FsdGVkX1/NF1jP3XeJ+vSQ7CeCZr3M4qHivCfjeFHyrl/hxgdBZ/1M86t7tv8gEJ659HykS4fgsmEhsNzY73p3LWJCkh50kAm/vYWvjeZw1CVCvCs4tpiuYtjk6U5y8xkAzX8eKxGaV7Q/Yq60tERnBXebPyYyej2juBYUoS3xF7mRE0gKfy+eZj/7L0/BxTDs130kG9QGO1+rZmQwDCcTLb92mjp0Yn4ynovoR3wqn5Npe24azLFwfkHinkasWV6Aq8Ol3R8oZE7B8hErhZKa5SWaPVYjVySBckAbIi3rVTu3P6kbfAiawSKfZMIO5rZlW2PP2qlkO04ug7H78seqCrM0nuOisqudA+XHwdzzw0BINoyE8ItNkLlniVKfdfU9MY65zzc2ulbCXUZNTNjktgog5WDNgLDE94DYTmzrNEFV7GknQyi+tuSmx8RGPkmiIRh1g/YNfIIquVikvnpJUqy8UVcYPCs2HzHr+WKq+XlhHh/7+YFvya5cEXfFQhsRhA+nhDP2wOpV9jxKPJaYgEPy7v0EfsXUWkdtFu3Zk4fqTc9uTTdgpsWfb7vpo5m4KZKCRJHyODbCSNRJsl/9tNyosZuevBJAgF6DNHUGVyVXpJCLtMZQBN6oGGVTVqmRGo3YHooft5cACEwVdrNv9Cxb/bMSY/RgMFVx1ufZKvn8U84HetoEQI0vTSlKfsCURuzVAsHOXkn8D+VPZUl41ug1zV9Ph3Y0wEjorIA3czFgXKRIAKwX04ek/Um/IgQR0cc6ujqnNonYRBQxd4Cb0hqMVkvDsrvn/lQg+RoHsRAO+WuLjdxJ/f/FjejkYir3h4S0KZez2l4SyTFL2UPjZfoROg/nxOeoXtAsw55nEB1XYyn3yveTSGQH+53aBpu7Gr2Qjtev9sdRFXHDQ3FHH+iAKhzhVtqyLjYvQ1j1Nwp0WE7L8q4wySIMWU13jsT3z+YqLoUPNumfDLC
 NN4mHbEf
 MHhjaO019urPvAzQRP4nWDRHN6hwerRtC17FZFrLQV8EKGXsmF9R/Fy+keXMGddFfVdrCpWZPjCDpAwEoYFxpG25qnpm6rLmkgzo4LHIAPPVAD8bugr2FzVJ7uEq1zcrY6PpmTZL+/uCrzgLMBZVKSqhls+j8QANmvJw9CWrCGwHffYvYV55BG60jdxPZCaQsgddnvfpVzp23RI+oiZ5F+Z29OizA0dpQyLa5nO3u9PCE9HW/TLkKXoTDiFUVP3d4OeHQRs4j8jjsMn3xXOT/wq3wh9aMJrfGeOCJ+UTJQtxOeFI7GtCdFjYRrjw1TiQDuZRvEFC6+lvoMzi12yUCNeUDZxvy+ZOnR4sL+G+8cUfbtAq39KlnfA+sLdeDADYmsUVh1PTRLTDlAnhPqh7UrZz49iTbIbTL5uIhl/ryBD+YzMvEUiSfQ6tdjn/yhe3T5ATFv+CjSs6ZFz0DVEIlfxnlhVb2IPz832pptmQz4T6CZHb6TOsQwgmsfi/vhP3R0q37gKG16pM/Zo55aPHbjMGM3h+icFYvaPCCjNdkMhPkEwYZdUr7Bb7rcjTA1NrScMRs2B3ePoHx528zNHc2QGj/nxY5TeXqa3Ld8xej0ZiggVwpkAZbhcFdxk6+gfwNVcMcTreFIVwCo4K8QY8KGsrvpRB8Yk1HKch/CSCXK/w55eZndSSf64j6s+1i53P9B66ziVdv/qf3SMk=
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

LUO already logs the number when it boots after a live update, but our
collector can't rely on kernel logs from every host. Add it as
incoming/liveupdate_num, next to the incoming state.

Reviewed-by: Pasha Tatashin <tatashin@kernel.org>
Signed-off-by: Chris Down <chris@chrisdown.name>
---
 Documentation/ABI/testing/sysfs-kernel-liveupdate | 9 +++++++++
 Documentation/userspace-api/liveupdate.rst        | 2 ++
 kernel/liveupdate/luo_core.c                      | 5 +++++
 kernel/liveupdate/luo_internal.h                  | 2 ++
 kernel/liveupdate/luo_sysfs.c                     | 8 ++++++++
 5 files changed, 26 insertions(+)

diff --git a/Documentation/ABI/testing/sysfs-kernel-liveupdate b/Documentation/ABI/testing/sysfs-kernel-liveupdate
index 26f27c94990b..3d222c49d1f7 100644
--- a/Documentation/ABI/testing/sysfs-kernel-liveupdate
+++ b/Documentation/ABI/testing/sysfs-kernel-liveupdate
@@ -24,6 +24,15 @@ Description:	read only
 		the underlying KHO handover.
 Users:		system monitoring
 
+What:		/sys/kernel/liveupdate/incoming/liveupdate_num
+Date:		Dec 2026
+Contact:	liveupdate@lists.linux.dev
+Description:	read only
+		LUO sequence number passed by the previous kernel. Reads 0
+		if no LUO state was handed over, 1 after the first live
+		update in a sequence, and increments with each update.
+Users:		system monitoring
+
 What:		/sys/kernel/liveupdate/incoming/sessions/count
 What:		/sys/kernel/liveupdate/incoming/files/count
 Date:		Dec 2026
diff --git a/Documentation/userspace-api/liveupdate.rst b/Documentation/userspace-api/liveupdate.rst
index d9d7b5f9a39b..1093406743d5 100644
--- a/Documentation/userspace-api/liveupdate.rst
+++ b/Documentation/userspace-api/liveupdate.rst
@@ -50,6 +50,8 @@ Monitoring
 
 ``/sys/kernel/liveupdate/incoming`` allows monitoring of incoming session
 and file retrievals without opening ``/dev/liveupdate``.
+``incoming/liveupdate_num`` gives the LUO sequence number for the current
+boot.
 See Documentation/ABI/testing/sysfs-kernel-liveupdate for the sysfs ABI.
 
 See Also
diff --git a/kernel/liveupdate/luo_core.c b/kernel/liveupdate/luo_core.c
index 27289ad969d2..1f526b445453 100644
--- a/kernel/liveupdate/luo_core.c
+++ b/kernel/liveupdate/luo_core.c
@@ -212,6 +212,11 @@ static int __init luo_late_startup(void)
 }
 late_initcall(luo_late_startup);
 
+u64 luo_liveupdate_num(void)
+{
+	return luo_global.liveupdate_num;
+}
+
 /* Public Functions */
 
 /**
diff --git a/kernel/liveupdate/luo_internal.h b/kernel/liveupdate/luo_internal.h
index d25ea4be76b9..24e488d0614e 100644
--- a/kernel/liveupdate/luo_internal.h
+++ b/kernel/liveupdate/luo_internal.h
@@ -118,6 +118,8 @@ struct luo_incoming {
 
 extern struct luo_incoming luo_incoming;
 
+u64 luo_liveupdate_num(void);
+
 static inline struct liveupdate_session *luo_session_from_file_set(struct luo_file_set *file_set)
 {
 	struct luo_session *session;
diff --git a/kernel/liveupdate/luo_sysfs.c b/kernel/liveupdate/luo_sysfs.c
index ab3f0f84b49a..a3adb3a7aa5a 100644
--- a/kernel/liveupdate/luo_sysfs.c
+++ b/kernel/liveupdate/luo_sysfs.c
@@ -23,8 +23,16 @@ static ssize_t state_show(struct kobject *kobj, struct kobj_attribute *attr,
 }
 static struct kobj_attribute state_attr = __ATTR_RO(state);
 
+static ssize_t liveupdate_num_show(struct kobject *kobj,
+				   struct kobj_attribute *attr, char *buf)
+{
+	return sysfs_emit(buf, "%llu\n", luo_liveupdate_num());
+}
+static struct kobj_attribute liveupdate_num_attr = __ATTR_RO(liveupdate_num);
+
 static struct attribute *incoming_attrs[] = {
 	&state_attr.attr,
+	&liveupdate_num_attr.attr,
 	NULL
 };
 
-- 
2.98.0


