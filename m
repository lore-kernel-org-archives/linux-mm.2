Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id E766C606B023
	for <linux-mm@archiver.kernel.org>; Tue, 29 Dec 2026 16:20:42 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=chrisdown.name header.i=@chrisdown.name header.a=rsa-sha256 header.s=google header.b=iiuHqLfB
Received: by kanga.kvack.org (Postfix)
	id A4F876B05B4; Tue, 29 Dec 2026 11:20:41 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 9D95D6B05B5; Tue, 29 Dec 2026 11:20:41 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 8A18F6B05B6; Tue, 29 Dec 2026 11:20:41 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0016.hostedemail.com [216.40.44.16])
	by kanga.kvack.org (Postfix) with ESMTP id 389486B05B4
	for <linux-mm@kvack.org>; Tue, 29 Dec 2026 11:20:41 -0500 (EST)
Received: from smtpin18.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay09.hostedemail.com (Postfix) with ESMTP id 42BAB809A9
	for <linux-mm@kvack.org>; Tue, 29 Dec 2026 16:20:40 +0000 (UTC)
X-FDA: 85597533840.18.8985F2E
Received: from mail-wr1-f41.google.com (mail-wr1-f41.google.com [209.85.221.41])
	by imf03.hostedemail.com (Postfix) with ESMTP id 3B28C20008
	for <linux-mm@kvack.org>; Tue, 29 Dec 2026 16:20:38 +0000 (UTC)
Authentication-Results: imf03.hostedemail.com;
	dkim=pass header.d=chrisdown.name header.s=google header.b=iiuHqLfB;
	spf=pass (imf03.hostedemail.com: domain of chris@chrisdown.name designates 209.85.221.41 as permitted sender) smtp.mailfrom=chris@chrisdown.name;
	dmarc=pass (policy=quarantine) header.from=chrisdown.name
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1798561238;
	b=fmhkO0aQhVVGjyBEs0nCvzCm/NEN9ScXFLbpSdOGhL9H7SPKW5arHdYW0iZ1LqdWNs3bJx
	SxCWfSMvuOdC7AZOBcKnRoozqc/6a3Awu1lsZ3mxEDmYw+Bemwb618pSgG8AKimqHre5ic
	FC9nPIXokEI8FbRvqtwH2NHtMHBuQbI=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1798561238;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=ynRjpJM/Zal9d0aQtHbMTqThF0qSBEEb5ZrS7jJBiFM=;
	b=fLzn0E1whPphP445dBpMpTYGiwHTyCfhiXpt40zKHwlgJw/M2ryP8sislAHgZU++TggZUA
	YQC4W8RPVMYufL2p2lbotYXkwqzx40sjgge0adKCokwDh4pewnQICXXLVkL4eouVDb6Ul4
	xZ9fBN3Y1qEfJxOxbB6hl+PbdZdeiuE=
ARC-Authentication-Results: i=1;
	imf03.hostedemail.com;
	dkim=pass header.d=chrisdown.name header.s=google header.b=iiuHqLfB;
	spf=pass (imf03.hostedemail.com: domain of chris@chrisdown.name designates 209.85.221.41 as permitted sender) smtp.mailfrom=chris@chrisdown.name;
	dmarc=pass (policy=quarantine) header.from=chrisdown.name
Received: by mail-wr1-f41.google.com with SMTP id ffacd0b85a97d-4efdb556955so3472192f8f.3
        for <linux-mm@kvack.org>; Tue, 29 Dec 2026 08:20:37 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=chrisdown.name; s=google; t=1798561237; x=1799166037; darn=kvack.org;
        h=user-agent:in-reply-to:content-disposition:content-type
         :mime-version:references:message-id:subject:cc:to:from:date:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=ynRjpJM/Zal9d0aQtHbMTqThF0qSBEEb5ZrS7jJBiFM=;
        b=iiuHqLfB9oHxGtsn/eRC8Uxf7eagehq8iibVd8lYDnMepMQzFYa1eKQBIL20W9Rn/B
         qftNoJtXRnmBZJ9dC8/i7FL4JYZw9IQa/zVyPqbke8/7CqDWKa0Glb0OQjIGweNiDiTK
         DKpYrzgu+rj2jmovsnSX2VV0i99GUspqrdH/o=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798561237; x=1799166037;
        h=user-agent:in-reply-to:content-disposition:content-type
         :mime-version:references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=ynRjpJM/Zal9d0aQtHbMTqThF0qSBEEb5ZrS7jJBiFM=;
        b=sC+xpXPHfrOg1JXpB3x8XumgYjjOAMo2s0TXp+qWhFlSAX7N1gxs0LHmZxYxhWrUKQ
         lHUQXgFy1zNTqk3gOxqxnH5rGVWfSYp35Bmxr/uSveafdD1Igonq9kKF3pbvWFYRBgvh
         7JrEeJJiSu1tJvGAZM8oJ7C2AKdWNAYphJIrG2nS8gNTaKSWpPON8mOzGnyAXV2PQfn7
         dRtKtzdbKLASYP4t4clNIUwNrbxsKc0vFiLImhyBl3EELmDHXCkxtDQkDNjebVJhZOdE
         J+t1V1puX6ul2jIiF8mphb5dA64xvXoy+cu3oD87fFxHA49GZ4OtCAtLM8+kFuF7SvR+
         iIDA==
X-Forwarded-Encrypted: i=1; AL+hErE47xVazj3MrQyrMBGiqmH1fjBXSkyJoXNDzkZa1SkF9K+k9RMRDskWMFnzstzQEHO2+2gRyg3V+Q==@kvack.org
X-Gm-Message-State: AB4q+uEZSLJ+k8xGWb5PATijYjybpZGaEzg1RytP++psTQXli8aMmznF
	TN4r8Wqo+IfLD3Nqpo1huE+Q8cXHcsDCu836aJy9iOoHqowoN/7VaoAOHiRqkv9kuok=
X-Gm-Gg: AZFdTZemy2hwXhlqqooCurm9pLvLHn3VpRdZsDfPrY+NayO72fYaH8W3obGCtZag/bV
	46a94x0v0m1jXkju3DM6nsJfp2VSJifsnAFJaxs2BGOGo+0y3ZsYfQ3vtGCFOCIB/bf4SmIaDOb
	V9KMCti/eUdR2G29vXTB4Eisrq6DorXQLIjJ2Q/PADlFCk0gtbwYEPhancfzYvg5VPjktllP6qC
	nlL3JI3qZcn44iHfrtXAoToQVkB3iMGvO4qHoCugaKXMW4Do/terPzX+ns41qQdrY26C0Qnl7DJ
	ri3+8B8sUYiNaR3rdfjuMdVfCWdQtoCtTlN+fGJNJAfsq/z5+pvv0fzJWKJ2TaPRGYaF2O3I8dh
	sRX54giDxYDKOA1MTrwRD0vDpNaYnvPaVC40eK8eeYVK3F3NeNA4yoUD+eCim1LI5QzLtxkBdxw
	8dDchAFRE043fXt+HsiJvpKHkLpQWMShr+48dKzUJrGn3NwRqmnDzpTcaDbSrcPsJtn14ap5Dfs
	jTy2ghvCEFbQfhpt9F7TehvfTXPK/PcJE58NV+T0z4eXnOhKGWENUvUlrtDZRl8X95QOmY9UBxO
	RnFpExrwOBKY4psVDEI0rcXxaPwOpkAADUZWCA7UC0CA9BkQyE9jA+qLG+JnzxJPQJ8H6s5vTPU
	oo5T4AP/PltHrKa6iHxBNpfg+LzhgwmJXJChnmi85djU6RUU/DGavd4fmIiIRSTucYoLo2H1NtJ
	ytrE/+mXwNUZkC3QbgMGV8RIvCYD5fVxLXseF77z9Hohbsa+YouTYlSnKqxq+19CqjMBJ7CLOow
	Si3ZuGJ14th
X-Received: by 2002:a05:6000:25ca:b0:4f1:5493:5cdd with SMTP id ffacd0b85a97d-4f154936057mr22269994f8f.37.1798561236894;
        Tue, 29 Dec 2026 08:20:36 -0800 (PST)
Received: from chrisdown.name ([2600:1900:0:4a05::c00])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4effa7a9f11sm45703030f8f.15.2026.12.29.08.20.33
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 29 Dec 2026 08:20:36 -0800 (PST)
Date: Tue, 29 Dec 2026 16:20:26 +0000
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
Subject: [PATCH v4 2/8] liveupdate: expose incoming session state in sysfs
Message-ID: <9f058b8bf37126f1a03153092c28f2e90364821a.1798561164.git.chris@chrisdown.name>
References: <cover.1798561164.git.chris@chrisdown.name>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <cover.1798561164.git.chris@chrisdown.name>
User-Agent: Mutt/2.5 (7c45efdf) (2026-12-19)
X-Rspam-User:
X-Rspamd-Server: rspam06
X-Rspamd-Queue-Id: 3B28C20008
X-Stat-Signature: wfidw9y5bq9i8gmgp4679qzpgyxcuqp6
X-Spam-Status: No, score=-22.5 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,
	MENTIONS_GIT_HOSTING,SPF_HELO_PASS,SPF_PASS,USER_AGENT_SANE_1
	autolearn=ham autolearn_force=no version=4.0.1
X-HE-Tag: 1798561238-568459
X-HE-Meta: U2FsdGVkX1+knt8w4at9bCqOC/u9Dov1JcJxe/kYm+JPCVFEJ6J3vUuZMXzi4K0tdu0rtLzxIsKM7ChOeZTKHOnXv/x98SpqV2N/+DKlPClYeqPHu9qKxfhackeHj6ZzgGzdDgLJxUsOB4LGr1VySMgS2JfQIdzkQRkEnv9lvLpaaKBhN621kjHyhc2Hi7LoB3vF+saIf+vktpDx1pz+v0xuwBkGlMoCKydZBygttY8hWVegGneopbtquOaE4zLKZgVAV+thUo9Pw0cq+Ro1tk8hx0boQiVu1LsOq85QP0rs+Ok89nFJLBNZc0y+eBPh7rrAGKaPbP4DPdL7w7KOw7I/dsmo2vuTtKX2LTVZqmS4//Cwn4/Wpbd1Pe3w/RBh7om+Qa3enu4PAcA0N3ALMWrY9cLkTkT5qarfloaLztGTXwoMPSK7VLQukAqv/+MscTa9jYFNtEhRoqQUF+Qc4tpCa+84aFS8kCew6i/MURs23pB5JxXls1Zi/YOZmV4y0SKy8OyaQJpPp+lTwssXopd8/lpt2C5UB9nsXThlRaxM8PuHl5zzeEIpo8tPA2ODXPiI+YXuJ3CcHXT1d3TyhTw45t22CPuKKjurjpiY5FSSMytSbpa+t8hg7R8qwCYLKFOvtniBn88XsD0Kqt6Lsy8nBdAUMw1O9Csqc7yoUzBE4jRjcnDZ5kdMbmsUdWAOxGD1dQVMLCLenoVjEI/SkTYqtBl1MQRbxJKRDbCIU/hsrENxRg0LVZhGeV3gpO8r2YsY+Gq8hsHm97gICZgofKDyNOuYTwshvwo0DmsX/AjGrcrI4+zgj+l5D+lUww7bEbteE0CIWjIdMBN1XYMrWGrPKf1kpqd6GQJnCdkKWUTYk/8N2NYUv/PtjWLQueBHFOU24GsSTiNeAbSmi1hfcoXPirxC74WG30zRVAhTufvB0jI1uBWCdBJyFT7GI/tFK4S8hpbBGwTX75wgK7X
 usuwPyds
 c+JxhDk/aqlRIab7GnJKBmEigCdO7iMhQrS4rwVEt16GTWawsxKPdXzKqsxUUMpA8Ip0A0NK3riCkb+0wLUa/QwFtf24l+3lu6tJm6q9Gp/syDxqb4SWXNbcclqtPBePwJ63Yw8Bffdp3YLD+ScVtAaD5R3QK3kENj9fXc2rh5gJH/CvY69kJsuevdr90v7wmBj2cuC0xlA+Mw3emHpiXiFazR7jqrJyQRRaq2mxaTmCuD4w9PCb2U3A1ZVCHxKbrKPPEgPtjVkreqyCRBpsyew37GU4426lA0PDqWHyhvHZAkkWyAWEHi+P8EASX6iSrpn2KOdQ1hVS9E8hUJvZAxPV2OqpH9umQHrx6OMvCbCb31E+MwXnDCzGsPcioyzTOzkre8QQgOIxMrdEWs+UJVBNZaptuCqRwO3edvlCDHD5b2tlbdYKvm7PtiSJ6g/fikaOP0MV7d1WxZpdmEaLfxavAcwnsiIlv+s8iY+6udp13q7JNJYxsVbLlenkbTf9RQAX6qlekP5iLOna+SJf4+q5vxpfXiSwNJ5uIH8m+0aOYmNtNUBz75/FaPBfSazaKbtK7nk0lojPbngiNc5ipaFwDVffy59VJgXLsa5/nvX2PmpYq/dC1PFAlHxQvN2/x8yx16dr46URHEp6LYgIup1a/62b6Xw/loUS0GmOQ1rCSK/tHUdcfBresT5ng1bP8k8klUVepoB69z6vKevKvToelaNhTTIxFsQQTikJNNd3ivL/WTZHN5Psc3wpajV3yGkTlUF0Pj+QNdK4=
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

At Meta, we want to use live update to upgrade hypervisors in place and
preserve service fd stores across systemctl kexec. Our kernel rollout
stops automatically when host health checks fail, and it needs to stop
if the new kernel can't give back state that a VMM or service handed
over.

Today only the process that opens /dev/liveupdate learns whether the
incoming sessions could be deserialised. Opening /dev/liveupdate to
check would itself trigger deserialisation on the first open and can get
in the way of the real restorer because the device is exclusive-open.
The collector polls procfs and sysfs, so it needs a result it can read
after the event.

Expose the incoming deserialisation state as
/sys/kernel/liveupdate/incoming/state, so a collector can stop the
rollout on state=failed.

LUO has no sysfs directory yet, so this adds /sys/kernel/liveupdate in
its own file, luo_sysfs.c. incoming/ is a kobject of its own rather than
an attribute group, so that the next patch can add directories below it.

Signed-off-by: Chris Down <chris@chrisdown.name>
---
 .../ABI/testing/sysfs-kernel-liveupdate       | 22 +++++++
 MAINTAINERS                                   |  1 +
 kernel/liveupdate/Makefile                    |  2 +
 kernel/liveupdate/luo_core.c                  | 11 +++-
 kernel/liveupdate/luo_internal.h              | 30 +++++++++
 kernel/liveupdate/luo_session.c               |  3 +
 kernel/liveupdate/luo_sysfs.c                 | 65 +++++++++++++++++++
 7 files changed, 132 insertions(+), 2 deletions(-)
 create mode 100644 Documentation/ABI/testing/sysfs-kernel-liveupdate
 create mode 100644 kernel/liveupdate/luo_sysfs.c

diff --git a/Documentation/ABI/testing/sysfs-kernel-liveupdate b/Documentation/ABI/testing/sysfs-kernel-liveupdate
new file mode 100644
index 000000000000..1e01b9daebb0
--- /dev/null
+++ b/Documentation/ABI/testing/sysfs-kernel-liveupdate
@@ -0,0 +1,22 @@
+What:		/sys/kernel/liveupdate/incoming/
+Date:		Dec 2026
+Contact:	liveupdate@lists.linux.dev
+Description:
+		Incoming Live Update Orchestrator (LUO) state.
+		Present when live update is enabled. Each attribute is read
+		independently.
+Users:		system monitoring
+
+What:		/sys/kernel/liveupdate/incoming/state
+Date:		Dec 2026
+Contact:	liveupdate@lists.linux.dev
+Description:	read only
+		Status of incoming LUO sessions:
+
+		- "none": No sessions were handed over.
+		- "pending": Deserialization has not finished. It starts on
+		  the first open of /dev/liveupdate.
+		- "deserialized": The sessions can be retrieved.
+		- "failed": Deserialization failed. Opening /dev/liveupdate
+		  returns -EIO.
+Users:		system monitoring
diff --git a/MAINTAINERS b/MAINTAINERS
index bbd8d7748bd7..875e1f32d5e7 100644
--- a/MAINTAINERS
+++ b/MAINTAINERS
@@ -15546,6 +15546,7 @@ L:	linux-kernel@vger.kernel.org
 S:	Maintained
 C:	irc://irc.oftc.net/liveupdate
 T:	git git://git.kernel.org/pub/scm/linux/kernel/git/liveupdate/linux.git
+F:	Documentation/ABI/testing/sysfs-kernel-liveupdate
 F:	Documentation/core-api/liveupdate.rst
 F:	Documentation/mm/memfd_preservation.rst
 F:	Documentation/userspace-api/liveupdate.rst
diff --git a/kernel/liveupdate/Makefile b/kernel/liveupdate/Makefile
index b73e19587f7f..9e339f70cdcc 100644
--- a/kernel/liveupdate/Makefile
+++ b/kernel/liveupdate/Makefile
@@ -14,4 +14,6 @@ luo-y :=								\
 		luo_flb.o						\
 		luo_session.o
 
+luo-$(CONFIG_SYSFS)			+= luo_sysfs.o
+
 obj-$(CONFIG_LIVEUPDATE)		+= luo.o
diff --git a/kernel/liveupdate/luo_core.c b/kernel/liveupdate/luo_core.c
index 34422b81beaf..27289ad969d2 100644
--- a/kernel/liveupdate/luo_core.c
+++ b/kernel/liveupdate/luo_core.c
@@ -75,6 +75,8 @@ static struct {
  */
 DECLARE_RWSEM(luo_register_rwlock);
 
+struct luo_incoming luo_incoming;
+
 static int __init early_liveupdate_param(char *buf)
 {
 	return kstrtobool(buf, &luo_global.enabled);
@@ -198,10 +200,15 @@ static int __init luo_late_startup(void)
 		return 0;
 
 	err = luo_state_setup();
-	if (err)
+	if (err) {
 		luo_global.enabled = false;
+		return err;
+	}
 
-	return err;
+	if (luo_sysfs_init())
+		pr_warn("failed to create /sys/kernel/liveupdate\n");
+
+	return 0;
 }
 late_initcall(luo_late_startup);
 
diff --git a/kernel/liveupdate/luo_internal.h b/kernel/liveupdate/luo_internal.h
index 6c034be2d390..7022854febda 100644
--- a/kernel/liveupdate/luo_internal.h
+++ b/kernel/liveupdate/luo_internal.h
@@ -77,6 +77,30 @@ struct luo_session {
 
 extern struct rw_semaphore luo_register_rwlock;
 
+/**
+ * enum luo_incoming_state - Deserialization state of incoming sessions
+ * @LUO_INCOMING_NONE: No incoming sessions.
+ * @LUO_INCOMING_PENDING: Deserialization has not finished.
+ * @LUO_INCOMING_DESERIALIZED: Sessions are ready to retrieve.
+ * @LUO_INCOMING_FAILED: Deserialization failed.
+ */
+enum luo_incoming_state {
+	LUO_INCOMING_NONE,
+	LUO_INCOMING_PENDING,
+	LUO_INCOMING_DESERIALIZED,
+	LUO_INCOMING_FAILED,
+};
+
+/**
+ * struct luo_incoming - Incoming session state
+ * @state: Deserialization state.
+ */
+struct luo_incoming {
+	enum luo_incoming_state state;
+};
+
+extern struct luo_incoming luo_incoming;
+
 static inline struct liveupdate_session *luo_session_from_file_set(struct luo_file_set *file_set)
 {
 	struct luo_session *session;
@@ -123,6 +147,12 @@ int __init luo_flb_setup_outgoing(u64 *flbs_pa);
 void __init luo_flb_setup_incoming(u64 flbs_pa);
 void luo_flb_serialize(void);
 
+#ifdef CONFIG_SYSFS
+int luo_sysfs_init(void);
+#else
+static inline int luo_sysfs_init(void) { return 0; }
+#endif
+
 #ifdef CONFIG_LIVEUPDATE_TEST
 void liveupdate_test_register(struct liveupdate_file_handler *fh);
 #else
diff --git a/kernel/liveupdate/luo_session.c b/kernel/liveupdate/luo_session.c
index 6ea2d3d36f70..d4e895cdbae9 100644
--- a/kernel/liveupdate/luo_session.c
+++ b/kernel/liveupdate/luo_session.c
@@ -547,6 +547,7 @@ int __init luo_session_setup_incoming(u64 sessions_pa)
 		return err;
 
 	sh->active = true;
+	luo_incoming.state = LUO_INCOMING_PENDING;
 	return 0;
 }
 
@@ -624,12 +625,14 @@ int luo_session_deserialize(void)
 	}
 
 	kho_block_set_destroy(&sh->block_set);
+	WRITE_ONCE(luo_incoming.state, LUO_INCOMING_DESERIALIZED);
 
 	return 0;
 
 save_err:
 	kho_block_set_destroy(&sh->block_set);
 	saved_err = err;
+	WRITE_ONCE(luo_incoming.state, LUO_INCOMING_FAILED);
 	return err;
 }
 
diff --git a/kernel/liveupdate/luo_sysfs.c b/kernel/liveupdate/luo_sysfs.c
new file mode 100644
index 000000000000..87b423ac8c2b
--- /dev/null
+++ b/kernel/liveupdate/luo_sysfs.c
@@ -0,0 +1,65 @@
+// SPDX-License-Identifier: GPL-2.0-only
+
+#include <linux/errno.h>
+#include <linux/init.h>
+#include <linux/kobject.h>
+#include <linux/sysfs.h>
+#include "luo_internal.h"
+
+static const char * const luo_incoming_state_names[] = {
+	[LUO_INCOMING_NONE]		= "none",
+	[LUO_INCOMING_PENDING]		= "pending",
+	[LUO_INCOMING_DESERIALIZED]	= "deserialized",
+	[LUO_INCOMING_FAILED]		= "failed",
+};
+
+static ssize_t state_show(struct kobject *kobj, struct kobj_attribute *attr,
+			  char *buf)
+{
+	enum luo_incoming_state state = READ_ONCE(luo_incoming.state);
+
+	return sysfs_emit(buf, "%s\n", luo_incoming_state_names[state]);
+}
+static struct kobj_attribute state_attr = __ATTR_RO(state);
+
+static struct attribute *incoming_attrs[] = {
+	&state_attr.attr,
+	NULL
+};
+
+static const struct attribute_group incoming_group = {
+	.attrs	= incoming_attrs,
+};
+
+static const struct attribute_group *incoming_groups[] = {
+	&incoming_group,
+	NULL
+};
+
+int __init luo_sysfs_init(void)
+{
+	struct kobject *luo_kobj, *incoming_kobj;
+	int err;
+
+	luo_kobj = kobject_create_and_add("liveupdate", kernel_kobj);
+	if (!luo_kobj)
+		return -ENOMEM;
+
+	incoming_kobj = kobject_create_and_add("incoming", luo_kobj);
+	if (!incoming_kobj) {
+		err = -ENOMEM;
+		goto err_put_luo;
+	}
+
+	err = sysfs_create_groups(incoming_kobj, incoming_groups);
+	if (err)
+		goto err_put_incoming;
+
+	return 0;
+
+err_put_incoming:
+	kobject_put(incoming_kobj);
+err_put_luo:
+	kobject_put(luo_kobj);
+	return err;
+}
-- 
2.98.0


