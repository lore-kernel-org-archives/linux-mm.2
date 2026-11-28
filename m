Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 7B17B60A2608
	for <linux-mm@archiver.kernel.org>; Sat, 28 Nov 2026 18:27:46 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=chrisdown.name header.i=@chrisdown.name header.a=rsa-sha256 header.s=google header.b=G0M33u+i
Received: by kanga.kvack.org (Postfix)
	id 4F9F26B05B5; Sat, 28 Nov 2026 13:27:40 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 4AAEA6B05B6; Sat, 28 Nov 2026 13:27:40 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 399696B05B7; Sat, 28 Nov 2026 13:27:40 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0016.hostedemail.com [216.40.44.16])
	by kanga.kvack.org (Postfix) with ESMTP id A20FD6B05B5
	for <linux-mm@kvack.org>; Sat, 28 Nov 2026 13:27:39 -0500 (EST)
Received: from smtpin23.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay06.hostedemail.com (Postfix) with ESMTP id DF26FA83DA
	for <linux-mm@kvack.org>; Sat, 28 Nov 2026 18:27:38 +0000 (UTC)
X-FDA: 85485360996.23.E7BE13D
Received: from mail-yx1-f45.google.com (mail-yx1-f45.google.com [74.125.224.45])
	by imf06.hostedemail.com (Postfix) with ESMTP id E2AB8180009
	for <linux-mm@kvack.org>; Sat, 28 Nov 2026 18:27:36 +0000 (UTC)
Authentication-Results: imf06.hostedemail.com;
	dkim=pass header.d=chrisdown.name header.s=google header.b=G0M33u+i;
	dmarc=pass (policy=quarantine) header.from=chrisdown.name;
	spf=pass (imf06.hostedemail.com: domain of chris@chrisdown.name designates 74.125.224.45 as permitted sender) smtp.mailfrom=chris@chrisdown.name
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1795890457;
	b=cdigw8FWiL4T9QeJX1ubGO/uXNQm5OnbcJketn4LzkLkSuQiHf++4jN6ZPhOKB4CgCQ7pf
	s18l+T9BtVk6R7KocxVC62vfZDwMH+jXVYoLQTxSIDle5Swq/iRVIEOyXNRt7qJWBhL+Wc
	l3P+lTxAcJWvVuIvuyOTbVfy2UrsBgc=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1795890457;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=herPMHPokgx3q7klLpgUehruDwzqYgIa/ATg6qpJFmw=;
	b=NF5AbFJ2orNk5jlgkVXoPW4ZaVwm8ZOMmAttptpPm/eoGcb0fqtjRLDsWFsX/JDNRy2LE9
	8e1zmXc15thTlva2G3F8kqEcVbaQ6qA+WN4rX2J1lm2KHpvQRbgvMWDlR6eC9ebw9wbOJo
	8oEuc+xegPclJQ69rbfP8EYR9qM04Ys=
ARC-Authentication-Results: i=1;
	imf06.hostedemail.com;
	dkim=pass header.d=chrisdown.name header.s=google header.b=G0M33u+i;
	dmarc=pass (policy=quarantine) header.from=chrisdown.name;
	spf=pass (imf06.hostedemail.com: domain of chris@chrisdown.name designates 74.125.224.45 as permitted sender) smtp.mailfrom=chris@chrisdown.name
Received: by mail-yx1-f45.google.com with SMTP id 956f58d0204a3-67db5e13b0cso8123628d50.3
        for <linux-mm@kvack.org>; Sat, 28 Nov 2026 10:27:36 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=chrisdown.name; s=google; t=1795890456; x=1796495256; darn=kvack.org;
        h=user-agent:content-disposition:content-type:mime-version:cc:to
         :subject:from:references:in-reply-to:message-id:date:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=herPMHPokgx3q7klLpgUehruDwzqYgIa/ATg6qpJFmw=;
        b=G0M33u+ioenSB5auIUaJ+lMRnNR6K3sziTUnCyn9mJwKAzHROoIpyoYYqgiGWYUKSk
         IqSol+x0UKsfU1v8OCBMOvUI/qDKXV+uAy9ys6cfYdJQ8YaZLyXDqd2nPn0pg7Q+9Mqr
         0f5sm43a2V/NdY52u9FW6P4Ka5hCsgGW7T5a8=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1795890456; x=1796495256;
        h=user-agent:content-disposition:content-type:mime-version:cc:to
         :subject:from:references:in-reply-to:message-id:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=herPMHPokgx3q7klLpgUehruDwzqYgIa/ATg6qpJFmw=;
        b=CIfuVP+hUjwAyHhfUQa4flx2sBtM+zZio5QhZj9XmjoGZoIMZOlWztP3rGX0HjChn9
         nM+NvzdqydMiQv4Dt+DXL4B4n9dOe2OCBxmRsBiv8mqwlAowF3RNTqdaPqDZrr37Q8oM
         KCh6AIR1ypwbImwgalGu806HeESjMrOXepSZF7ybDTn9PHfgSH4O7eswpuulZ4DQlSE4
         fHbI0lWXhNTxR1cNYVc/Yk5SfyekMKfkcWGPk2xmIvyLUUfC641FyoG1K8IVRj6Wqbud
         YnupvCumW+J2asDdFtNyU6e8irvB0Ttdd1roJme7psYaImTtAxUAJYwKROLFwSHnbgum
         z8mw==
X-Forwarded-Encrypted: i=1; AL+hErGtTZ7mckRY4BEXiCXZf0G9Waw38mADR/degQZ4FhYe+n5k0xL7re/0hxK06pLhdxQa7gVMzTj+Qg==@kvack.org
X-Gm-Message-State: APuU4Z94u/IIOdvPDWZIwvCa9tWRfNwLIC+egCCxduXJ0HDtHQ2hg0SN
	lLIEXuDP2HaDmAAaovrWjvRIxSSijK5n6iLa7E33gUqHu7Ebs0AiO+H1xR5lG7m8E38=
X-Gm-Gg: AZFdTZe27MFNp5uVpVZO0WjZv5BYpRlGc/W37cwHB9Mx/ax9e30X7JCA6rJcpnMM4Pj
	K8IEpEuWEpYDbzsIi2f18LjL44PKasagWEVravnpStS6NajlMA6g5wgCnHSu2Ghyt6Hq2t38kCQ
	a6MOwM1U+Uvc39zy3qOeb55g31dl6eTmMze2iybPJ4idydH8WAzqHYDoTrrMCBf8zTExa/2umkJ
	LkCGQp7RxB7PGyz/GtP4VWAMvxzDe0HM2oV1+W9I4FGlQrWgHI+PLvsPR5rtrwjITsRnAHukbc+
	53Uwd6+nMZYTnWwnOBbVdZqNVeHKLGSYGZl2KhbJfX6okXLaIv2Qe5UiUFZmKsOj/GZ8KYxvq8K
	aEuHw9MrGZrZNXLlz9vZjm42kcGrbPM1g6Qa+IGUIwKMDo/rgCQAAGgz3qBeq2XeV+UhEFmYmgc
	yAP0gMpzP8kOzGcIWfBIHX4pH61uKp65thPhigZUML76TgrCWAuEa+nfunTdxbYS5FW2YlL2wTa
	Qzx2djlla0JTn2paiYZoIe6j7qa49dqSo8jGz/7y6LfmYC94LjTcft7GEvxniMHA1SzEjiWAx4g
	SMjUezKsltUfGLaH6WieTHM5pbNSJp+N9L3Dz+nBnEZUiqhqBVySuuOkc2Y7OzfeVw8QVMg3MYe
	3k4mO5nRVipbwa7IzFrerCITgLkRVxiABoYfnQDf8HPbTaXg7Tj2+Eujnc/ssFWaD2HJdCg2q8H
	7iHeN4ILHqEjGkirpRdbwOU8G3Hc+Tpok8OOaoQxkgdYPTHX8QlCfujS42ab2Er1MOzMY9X9P0o
	o9IuHxr2YWw03II4Zx9j+w=
X-Received: by 2002:a05:690e:438d:b0:67d:a676:262c with SMTP id 956f58d0204a3-67df45165b1mr5810763d50.98.1795890456040;
        Sat, 28 Nov 2026 10:27:36 -0800 (PST)
Received: from [172.20.0.3] (c-73-207-185-9.hsd1.ga.comcast.net. [73.207.185.9])
        by smtp.gmail.com with ESMTPSA id 956f58d0204a3-67df330acc4sm12841529d50.4.2026.11.28.10.27.34
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 28 Nov 2026 10:27:34 -0800 (PST)
Date: Sat, 28 Nov 2026 10:27:33 -0800
Message-ID: <796edd4ceaa5cf5a28403dab816c04c47754c4df.1795857773.git.chris@chrisdown.name>
In-Reply-To: <cover.1795857773.git.chris@chrisdown.name>
References: <cover.1795857773.git.chris@chrisdown.name>
From: Chris Down <chris@chrisdown.name>
Subject: [PATCH v2 2/7] liveupdate: Make failed retrieves distinguishable from
 dropped files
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
X-Rspam-User:
X-Stat-Signature: bzzr6gjryyhyoqnwwpmyksuuhx9868cn
X-Rspamd-Queue-Id: E2AB8180009
X-Rspamd-Server: rspam10
X-Spam-Status: No, score=-22.3 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,
	MENTIONS_GIT_HOSTING,SPF_HELO_PASS,SPF_PASS,USER_AGENT_SANE_1
	autolearn=unavailable autolearn_force=no version=4.0.1
X-HE-Tag: 1795890456-39004
X-HE-Meta: U2FsdGVkX18jCKhPeHmQoCbebPrZ7xgiTmrLlRD4bT0hgzx6lacje+AvxrL577qup1Lyf9LPEloEr9JrYUAM74cSQ4j47FRY0gM1unET9f5ZBqiM79FSol1XSK9PK9nixt1XS3XUmhzZu/MWy2S+PfVWYmDDf4tDLVwzB6kZmQ7lbYlf/ECxtoHlNuF9VfhSkOf0OoKIsQKTjmpkUj/4de57L2TVfC9q2S1PYxkM3MQD9YrlaUDXhBEx4+SxF8Ff7C3KF3MIB7AUyOG5SNtqHDbkcY0yRuiqJtqlA/dtg6osE1P+SNp8BVyfAuBLV6BeHDqd4oSJnYREX8pEWa64LfpBLCRin+4DveCAmYzCnwWNCUN2HEaDjsD4nEKFdK+L9SdnA462AN3yFb2RWdGFxZx8jfBFgBNaQ9ppijQaZeuaw8IMrL3fN9g7D/Y+IBidxnEVabBH8iJAaL480qykfUMaSUdxFtz4NyxQfFXKdT3REC9bhoVOCxUna4XQZdquue1BEUbBMcYEEn5cPevPrx46nucXm535qvhjKonqAMTMTv0CYsTSFAgmCOWQZ+I3RCdp+N1KmQ037v2dFCO3LIcntZsmalZFTWml4Cubd/m1tk6FyhXqLbjnpm449w3y5O5Ad/Y11NMuNUUtuq0WomTW4hbjvMB4LrZtz1F+TsLLxBjnK6L6hpmY0zTH9B6nbVd3NxtbIoNDiR+C8ISQ8gsmQkp14yvpbEo7QIoe11GqsLPWDbu1rUizzh4f2pooQLSzds4GnkJ+0yKVf+f2LtVt8BAfhR+RqUKxirkG+mac7/XIPKB/+cg9jwi063feh03TQeP++NRBMdk5CREu1iM/xbk935b8N7H9e/VAUlWeUvLn1/OIV7LO7vmgiKg94OqvDZj13caFaD5rpkzlGWi9cPj0LEGLH7kF8dIG4ADLQSheVuw8UUyxiIiJ+5z+1g23Nb4uLyYYW2ABzb+
 FGIIQYdl
 noFOvErmVwQJe2wejX8/tt85Sq4Y6Qo73gJ0POkbystmfSi0OMXp4/3y8E6kI6aJ2QjV4V92mE+wTsguUOU5pNPl6ND1Wv+SlcKuSAICDtvq9NwJ+4tnSCpqbDYKzcAWKyZC4XkBMrUFHY71GfRWKdRBwzIOTlnxf/6EuwrGtpkMyW3sMBV85ro7qi3pidLiVFECo1czRGW3ZLHJVJF7Y3hp8scG5XpI+YgE5674jnICbb2Gvy7GvPO/ndyf4HYah/3y8VX+xgD3NphIW4lXlOZSrF6luq0oXo2uuYV5tNbxdE36/TSgdbn+yFu/3ydnaNnsoPJ1KVuvMK1ixbjcSxfSBoPFi2kiXTqp4+tX0y6ShhO3RIzFNvHoRfQViniS8XleNlYnMBlw8EyCMVXkH2kWv8IXcfNNc2KIB3ikW6Q/tunottuo3BbzFYL2A8/Lx5BxWjji7QS862ivDcRgXviebdpHI5V2QRBWGC9YhEqIXGK4Y9BXEGBmCIOSuTYP3xFPHcZon4SH1zteFSLRe5GsRQ00DksmOJtnsiYhRxEpTuMDYJ9HX2D9vmuyZULXvc9VUrQStmUQN13JJgmVojpCVSqWjbmW3NK3ejwI9kPOxWuFV4eiSzocHf/3i4GadoZaRLdwgDH6ovSsjVeUhT3ZtPB67P0lI4U7CoRQf1CvBvFlI7Ontd7ZySAARQ3b2bB1anm+NG0vzJKHsL/5KzGYVqhDbfmT31gIECwVvNcu3lEbIqzHpO7mxV+60waphoIlha3nWppM+oVwdSutc5b1MqtLncYoSL/grHjTYugyy/0sWX1irj0EF7AKMUeRK6fZJhtQMjD6m9MU=
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

At Meta, we want to use live update to upgrade hypervisors in place and
preserve service fd stores across systemctl kexec. Our kernel rollout
stops automatically when host health checks fail.

We need it to stop if the new kernel can't give back state that a VMM or
service handed over. We also want to track files that userspace never
asks for.

Today the process that tries a retrieve sees its error, but a fleet
collector can't see that error or tell whether a session went unclaimed.
Opening /dev/liveupdate to check would itself trigger deserialisation on
the first open and can get in the way of the real restorer because the
device is exclusive-open. The collector polls procfs and sysfs, so it
needs a result it can read after the event.

Let's expose the incoming deserialisation state and aggregate session
and file counts under /sys/class/misc/liveupdate/incoming/. A collector
can stop the rollout on state=failed or files_failed > 0, and track
files that were dropped or are still held. The session owner already
knows which VM or service it belongs to, so there is no need to expose
session names.

Signed-off-by: Chris Down <chris@chrisdown.name>
---
 .../ABI/testing/sysfs-class-misc-liveupdate   | 44 ++++++++++++++++
 Documentation/userspace-api/liveupdate.rst    |  7 +++
 MAINTAINERS                                   |  1 +
 kernel/liveupdate/luo_core.c                  | 50 +++++++++++++++++++
 kernel/liveupdate/luo_file.c                  | 16 +++++-
 kernel/liveupdate/luo_internal.h              | 34 +++++++++++++
 kernel/liveupdate/luo_session.c               |  6 +++
 7 files changed, 156 insertions(+), 2 deletions(-)
 create mode 100644 Documentation/ABI/testing/sysfs-class-misc-liveupdate

diff --git a/Documentation/ABI/testing/sysfs-class-misc-liveupdate b/Documentation/ABI/testing/sysfs-class-misc-liveupdate
new file mode 100644
index 000000000000..25e3b49d7aeb
--- /dev/null
+++ b/Documentation/ABI/testing/sysfs-class-misc-liveupdate
@@ -0,0 +1,44 @@
+What:		/sys/class/misc/liveupdate/incoming/
+Date:		Nov 2026
+Contact:	kexec@lists.infradead.org
+Description:
+		Incoming Live Update Orchestrator (LUO) state and counters.
+		Present when live update is enabled. Each attribute is read
+		independently.
+Users:		system monitoring
+
+What:		/sys/class/misc/liveupdate/incoming/state
+Date:		Nov 2026
+Contact:	kexec@lists.infradead.org
+Description:	read only
+		Status of incoming LUO sessions:
+
+		"none"          No sessions were handed over.
+		"pending"       Deserialization has not finished. It
+		                starts on the first open of /dev/liveupdate.
+		"deserialized"  The sessions can be retrieved.
+		"failed"        Deserialization failed. Opening
+		                /dev/liveupdate returns -EIO.
+Users:		system monitoring
+
+What:		/sys/class/misc/liveupdate/incoming/sessions
+What:		/sys/class/misc/liveupdate/incoming/files
+Date:		Nov 2026
+Contact:	kexec@lists.infradead.org
+Description:	read only
+		Number of sessions deserialized and number of files in
+		those sessions, respectively. Counts can be partial while
+		state is "pending" or after it changes to "failed".
+Users:		system monitoring
+
+What:		/sys/class/misc/liveupdate/incoming/files_retrieved
+What:		/sys/class/misc/liveupdate/incoming/files_failed
+What:		/sys/class/misc/liveupdate/incoming/files_dropped
+Date:		Nov 2026
+Contact:	kexec@lists.infradead.org
+Description:	read only
+		Number of successful retrieves, permanent retrieve failures,
+		and files discarded at session finish without a recorded
+		retrieve outcome, respectively. Retrieves and failures are
+		counted when they occur.
+Users:		system monitoring
diff --git a/Documentation/userspace-api/liveupdate.rst b/Documentation/userspace-api/liveupdate.rst
index cdd74627ab75..39bbb91d0dd4 100644
--- a/Documentation/userspace-api/liveupdate.rst
+++ b/Documentation/userspace-api/liveupdate.rst
@@ -45,6 +45,13 @@ For details, see:
 - `sd_pid_notify_with_fds(3)
   <https://www.freedesktop.org/software/systemd/man/latest/sd_pid_notify_with_fds.html>`_
 
+Monitoring
+==========
+
+Read ``/sys/class/misc/liveupdate/incoming/`` to monitor incoming
+sessions and file retrievals without opening ``/dev/liveupdate``.
+See Documentation/ABI/testing/sysfs-class-misc-liveupdate for the sysfs ABI.
+
 See Also
 ========
 
diff --git a/MAINTAINERS b/MAINTAINERS
index a946fbbd74f0..5c74e7dfcdc0 100644
--- a/MAINTAINERS
+++ b/MAINTAINERS
@@ -15524,6 +15524,7 @@ L:	kexec@lists.infradead.org
 L:	linux-kernel@vger.kernel.org
 S:	Maintained
 T:	git git://git.kernel.org/pub/scm/linux/kernel/git/liveupdate/linux.git
+F:	Documentation/ABI/testing/sysfs-class-misc-liveupdate
 F:	Documentation/core-api/liveupdate.rst
 F:	Documentation/mm/memfd_preservation.rst
 F:	Documentation/userspace-api/liveupdate.rst
diff --git a/kernel/liveupdate/luo_core.c b/kernel/liveupdate/luo_core.c
index 1b2bda22902d..ba174e9aae03 100644
--- a/kernel/liveupdate/luo_core.c
+++ b/kernel/liveupdate/luo_core.c
@@ -75,6 +75,8 @@ static struct {
  */
 DECLARE_RWSEM(luo_register_rwlock);
 
+struct luo_incoming_stats luo_incoming_stats;
+
 static int __init early_liveupdate_param(char *buf)
 {
 	return kstrtobool(buf, &luo_global.enabled);
@@ -423,11 +425,59 @@ static const struct file_operations luo_fops = {
 	.unlocked_ioctl	= luo_ioctl,
 };
 
+static const char * const luo_incoming_state_names[] = {
+	[LUO_INCOMING_NONE]		= "none",
+	[LUO_INCOMING_PENDING]		= "pending",
+	[LUO_INCOMING_DESERIALIZED]	= "deserialized",
+	[LUO_INCOMING_FAILED]		= "failed",
+};
+
+static ssize_t state_show(struct device *dev, struct device_attribute *attr,
+			  char *buf)
+{
+	enum luo_incoming_state state = READ_ONCE(luo_incoming_stats.state);
+
+	return sysfs_emit(buf, "%s\n", luo_incoming_state_names[state]);
+}
+static DEVICE_ATTR_RO(state);
+
+#define LUO_INCOMING_ATTR_RO(_name)					\
+static ssize_t _name##_show(struct device *dev,				\
+			    struct device_attribute *attr, char *buf)	\
+{									\
+	return sysfs_emit(buf, "%ld\n",					\
+			  atomic_long_read(&luo_incoming_stats._name));	\
+}									\
+static DEVICE_ATTR_RO(_name)
+
+LUO_INCOMING_ATTR_RO(sessions);
+LUO_INCOMING_ATTR_RO(files);
+LUO_INCOMING_ATTR_RO(files_retrieved);
+LUO_INCOMING_ATTR_RO(files_failed);
+LUO_INCOMING_ATTR_RO(files_dropped);
+
+static struct attribute *luo_incoming_attrs[] = {
+	&dev_attr_state.attr,
+	&dev_attr_sessions.attr,
+	&dev_attr_files.attr,
+	&dev_attr_files_retrieved.attr,
+	&dev_attr_files_failed.attr,
+	&dev_attr_files_dropped.attr,
+	NULL
+};
+
+static const struct attribute_group luo_incoming_group = {
+	.name	= "incoming",
+	.attrs	= luo_incoming_attrs,
+};
+__ATTRIBUTE_GROUPS(luo_incoming);
+
 static struct luo_device_state luo_dev = {
 	.miscdev = {
 		.minor = MISC_DYNAMIC_MINOR,
 		.name  = "liveupdate",
 		.fops  = &luo_fops,
+		.groups = luo_incoming_groups,
 	},
 	.in_use = ATOMIC_INIT(0),
 };
diff --git a/kernel/liveupdate/luo_file.c b/kernel/liveupdate/luo_file.c
index 9bda37b0dc4f..f8eee426d0bc 100644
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
+		atomic_long_inc(&luo_incoming_stats.files_retrieved);
+	else
+		atomic_long_inc(&luo_incoming_stats.files_failed);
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
+			atomic_long_inc(&luo_incoming_stats.files_dropped);
 
 		if (luo_file->file) {
 			xa_erase(&luo_preserved_files,
diff --git a/kernel/liveupdate/luo_internal.h b/kernel/liveupdate/luo_internal.h
index dac6644bfb18..504963fc9898 100644
--- a/kernel/liveupdate/luo_internal.h
+++ b/kernel/liveupdate/luo_internal.h
@@ -77,6 +77,40 @@ struct luo_session {
 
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
+ * struct luo_incoming_stats - Incoming session and file counters
+ * @state: Deserialization state.
+ * @sessions: Sessions deserialized.
+ * @files: Files in deserialized sessions.
+ * @files_retrieved: Files retrieved.
+ * @files_failed: Permanent retrieve failures.
+ * @files_dropped: Files discarded without a retrieve outcome.
+ */
+struct luo_incoming_stats {
+	enum luo_incoming_state state;
+	atomic_long_t sessions;
+	atomic_long_t files;
+	atomic_long_t files_retrieved;
+	atomic_long_t files_failed;
+	atomic_long_t files_dropped;
+};
+
+extern struct luo_incoming_stats luo_incoming_stats;
+
 static inline struct liveupdate_session *luo_session_from_file_set(struct luo_file_set *file_set)
 {
 	struct luo_session *session;
diff --git a/kernel/liveupdate/luo_session.c b/kernel/liveupdate/luo_session.c
index f1b86f701238..88959cc5bb8b 100644
--- a/kernel/liveupdate/luo_session.c
+++ b/kernel/liveupdate/luo_session.c
@@ -547,6 +547,7 @@ int __init luo_session_setup_incoming(u64 sessions_pa)
 		return err;
 
 	sh->active = true;
+	luo_incoming_stats.state = LUO_INCOMING_PENDING;
 	return 0;
 }
 
@@ -581,6 +582,9 @@ static int luo_session_deserialize_one(struct luo_session_header *sh,
 		return err;
 	}
 
+	atomic_long_inc(&luo_incoming_stats.sessions);
+	atomic_long_add(session->file_set.count, &luo_incoming_stats.files);
+
 	return 0;
 }
 
@@ -624,12 +628,14 @@ int luo_session_deserialize(void)
 	}
 
 	kho_block_set_destroy(&sh->block_set);
+	WRITE_ONCE(luo_incoming_stats.state, LUO_INCOMING_DESERIALIZED);
 
 	return 0;
 
 save_err:
 	kho_block_set_destroy(&sh->block_set);
 	saved_err = err;
+	WRITE_ONCE(luo_incoming_stats.state, LUO_INCOMING_FAILED);
 	return err;
 }
 
-- 
2.56.1


