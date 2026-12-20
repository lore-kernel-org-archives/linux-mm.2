Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 2B755606A332
	for <linux-mm@archiver.kernel.org>; Sun, 20 Dec 2026 21:42:03 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=chrisdown.name header.i=@chrisdown.name header.a=rsa-sha256 header.s=google header.b=eLvQ2uk2
Received: by kanga.kvack.org (Postfix)
	id 1587E6B05B8; Sun, 20 Dec 2026 16:41:43 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 12FC86B05B9; Sun, 20 Dec 2026 16:41:43 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id F3A746B05BA; Sun, 20 Dec 2026 16:41:42 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0017.hostedemail.com [216.40.44.17])
	by kanga.kvack.org (Postfix) with ESMTP id B13086B05B8
	for <linux-mm@kvack.org>; Sun, 20 Dec 2026 16:41:42 -0500 (EST)
Received: from smtpin28.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay07.hostedemail.com (Postfix) with ESMTP id 2E829161170
	for <linux-mm@kvack.org>; Sun, 20 Dec 2026 21:41:42 +0000 (UTC)
X-FDA: 85565683644.28.1FEF44D
Received: from mail-wm1-f47.google.com (mail-wm1-f47.google.com [209.85.128.47])
	by imf10.hostedemail.com (Postfix) with ESMTP id 46FD5C0015
	for <linux-mm@kvack.org>; Sun, 20 Dec 2026 21:41:40 +0000 (UTC)
Authentication-Results: imf10.hostedemail.com;
	dkim=pass header.d=chrisdown.name header.s=google header.b=eLvQ2uk2;
	spf=pass (imf10.hostedemail.com: domain of chris@chrisdown.name designates 209.85.128.47 as permitted sender) smtp.mailfrom=chris@chrisdown.name;
	dmarc=pass (policy=quarantine) header.from=chrisdown.name
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1797802900;
	b=UI+JBSzh/UXa/WAXu8dLUXIso1ineHpzHQNneec30lGVa7Q9vsEVMtVIV2i9L8UlssDXBe
	bda8uDFzU/LDtvCRwY/uvmzsabkVSojV1nz42/1iUtYI8uClcIAwvdFVBDSnvjuYVqKI4z
	Ad4Lz8zJEWVYE8Dr0HX85S9j6vcXjlo=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1797802900;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=ElKdVI3E9KnGSKYGB9ue/xL2jZOExXWSVJ0s72IIgyQ=;
	b=OQEz5KKGSwdkwfc4Z2APUK2WTWrS8hYXwymT71GV7bg34mWEzRszPRufekgIYmyPuixzSR
	6MbyFvAKyd0khM2XWf69u/qU/ylu558KSlbUNU4beZiMaZs7/AnzBFdJi9rUqoH5XTSGx3
	OI93bXZo8aTT5pprlbvEXjHUI8NpYa8=
ARC-Authentication-Results: i=1;
	imf10.hostedemail.com;
	dkim=pass header.d=chrisdown.name header.s=google header.b=eLvQ2uk2;
	spf=pass (imf10.hostedemail.com: domain of chris@chrisdown.name designates 209.85.128.47 as permitted sender) smtp.mailfrom=chris@chrisdown.name;
	dmarc=pass (policy=quarantine) header.from=chrisdown.name
Received: by mail-wm1-f47.google.com with SMTP id 5b1f17b1804b1-4ba013938d7so32081145e9.2
        for <linux-mm@kvack.org>; Sun, 20 Dec 2026 13:41:40 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=chrisdown.name; s=google; t=1797802899; x=1798407699; darn=kvack.org;
        h=user-agent:in-reply-to:content-disposition:content-type
         :mime-version:references:message-id:subject:cc:to:from:date:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=ElKdVI3E9KnGSKYGB9ue/xL2jZOExXWSVJ0s72IIgyQ=;
        b=eLvQ2uk2vzFRNJVcvo7ZzdQ2FKPq6OCPwC4mCWKjuYz7mgXBZrEYUwRC29Vsb788Rj
         Dw88ED+UQWUUSRsH9F/C6PkclK1x1lUbcEwi2FbuL37s6KJ4o+f1dnEum6hSQl8/HeJw
         vQBlqs0MnsdNmLEaevCY+FcMmPQC7RBnuszIo=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797802899; x=1798407699;
        h=user-agent:in-reply-to:content-disposition:content-type
         :mime-version:references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=ElKdVI3E9KnGSKYGB9ue/xL2jZOExXWSVJ0s72IIgyQ=;
        b=v4F4pi2CbbYm0mA2fYiElEOD0Pj0A6vqedJ0z1iL6eoS2/s6llCPUfFgOEWvK0m8Qg
         REYUSZNTzAOp91vWkt0Icrafmwr4AV0xn+b8MbhMieBEsa8gtMJTWjAhFJYlNG8AhyF6
         5II/ogp26wsDGpqJl7ExTAL+vBIr7BgnE5wzUCN/WDXfPJ1oG03D/Ealx+p4voETYF3n
         6+Lwl+5pUd70k8DvDcqd+Gmj9Q42eTMeKsVFYz4h9MQiVrrNOVWSUL3nzn1KAKUVJ0zu
         b30+k2pTChBPsPSKIDFcR6TOKCI9mL0+SXv5gZxuj5R0OA7nT5Yh+FJQVQMdMBams7N6
         B3gA==
X-Forwarded-Encrypted: i=1; AL+hErHMLa3dbS4r0cheoPwiS9f9aTsKXbhGHSPokJTRbvZ14e6IraqGxvK8rzRsyw6i8j5VL3fp/ZXiSw==@kvack.org
X-Gm-Message-State: AB4q+uH9nRvnA5Bnj2OKMw0hiJIkoaNQV4/2Ao86e1Qe92kf9Ssur8v+
	92E9y8ZotrorYqiDqTgdAxs9OLMlugSvvBUIpO9Q8GgVBbmUHR4sgftLanCKfsMp6vM=
X-Gm-Gg: AZFdTZePwzjVXjRHHTGI+ezbduC/619MPjdByn7ntHel7N4apQD/fACX8FW20zc6n+M
	2OAMZ/68YQeJv71KretQBVr5YK+tRBUUfFoFd6SV7FdGNoba2fcYBTah1LOKdYn4uBqQWHp1TsW
	vVt4Yk0m1wBS9Uptf7gFP/sHz7J+pAOHQKusCm8VqUIV8+gjKu/a/DF9InsUFUpXD2OIjsyzA50
	dBcbcagukz+AjddFZmfaPL+F6Z7klIRmDwvatj8VhbLcEtqetZ0KqxEKno/d9+VQuBNYmJK13yP
	TBo/k8wyvMHK4uXrlfGCinW1C3f11vP2QscwtMUCReF+EI38ey3qt6b0ss9gxKqQSVCWC5YVFvz
	7tzem3EWvHjiglsBB7I3q0sNSCNh7b4NXOdar9X7dElTDSk9k+4nAKgo+6yCzfA9UfjL7Z5P+Qa
	IubRaydJ3zb4KK5hTGutcajud62HPsUSdkeTJ/qHM/3N1KqW7K02KEL613uhSIxddkRwgZ6t/DL
	kFVfNJAB0gGawQDg0mJuJ0vULYoe5XBVYRGnSKmcfSKIsfbf9EMKoVg+FmWYFD3mDzrUYx3tWaP
	ItSpSOl7O7UjL7/wZuNwxE2KtwBGs717b77CDGdwovNQZ4Z0aHpapbfGiZbz2ViTkjXMVH5e16t
	VlfraPMTOc7ryw2VbmZBjyxxgqXKq0UiaipT/ReZcIXQIgwx8GAAQpfAzi+YUIe0wBiFasQghwb
	SCyUxb1P42OMiOn18hkvzMEzBiM4TN7DutAAOQ2lplNICFUUOVf0QCICS62lNw8cN5p+DeRReS/
	JheE535VrDt4mHcOhNtKqHDztJ5pyz9MBP7fdeO28waOWL9nQqaiANnIONElvl9
X-Received: by 2002:a05:600c:6612:b0:4bb:7581:2bb9 with SMTP id 5b1f17b1804b1-4bdb28ca2fcmr82319675e9.22.1797802899040;
        Sun, 20 Dec 2026 13:41:39 -0800 (PST)
Received: from chrisdown.name (82-69-42-66.dsl.in-addr.zen.co.uk. [82.69.42.66])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4efa786d8b7sm6428608f8f.12.2026.12.20.13.41.36
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 20 Dec 2026 13:41:37 -0800 (PST)
Date: Sun, 20 Dec 2026 13:41:35 -0800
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
Subject: [PATCH v3 7/8] liveupdate: expose the sequence number for
 consecutive live updates
Message-ID: <123b51b4c40cba184ce3a33c5ed30d090bb7df09.1797802756.git.chris@chrisdown.name>
References: <cover.1797802756.git.chris@chrisdown.name>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <cover.1797802756.git.chris@chrisdown.name>
User-Agent: Mutt/2.5 (7c45efdf) (2026-12-19)
X-Rspam-User:
X-Rspamd-Server: rspam06
X-Rspamd-Queue-Id: 46FD5C0015
X-Stat-Signature: fh8z5grt9tkbzkdcpsy73wwu9661shi6
X-Spam-Status: No, score=-17.5 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_SANE_1 autolearn=ham autolearn_force=no
	version=4.0.1
X-HE-Tag: 1797802900-606721
X-HE-Meta: U2FsdGVkX183ArAmvQMp7wUNKoVmByG8fiA5zavO7UVxH6IFt61TjJNYDKj2AeEJIoApo9zUkLvNFJexBYcBjSNxnH1drnbLRgcXreFhcdPJpTN4u9Brw7iE1MHUJh0V1VeG63t7NeXkGi+AMYkWsxizeXwHrHi2GS92th8/cn6gtWXbMEEp4vvIGVcWHQd+MIdPRG7kJY98yL5nownI0B5K3pcVOOS4WVGRPviKTGSEQXyr6DsoLxpjz2bO1BnkmXmc6H8ouMWUqfZSg4F2szLiD1s0HrNNw5t94qgZ3HYFc+RkKE27LHvOQyty0PBom9xMJuz6C8pW9yjA/2oIwVs+vCEU8XWX+9PKi4RnirgN3iL5FLsATiunRil//fvJAhLAlTW/NfITMJ83AlE1ll+OH+ILGIYDKByemH5IzGavsd6cMg/BYjHcigM9y2O3j7QWGz67/gKnR/sE657bl0GQYqkc/kShIYf0EgGrp6f5r1kG/35KqFoPofIOpYyPrS+0XLvCQEwf4HXelepHRNjC7xaux7x3UPNjSn5ND9tggjLMm6hGdxFKribl+P5u1w4B2mKYkMWTRigHsfsekheG5VNTlKdAUt7DvgIpXiHpzrSIXoBzQYQI7ZA4NbNJOb1f1Y/It0PRhgKzN2J/Wu/R26Wi4mw5F/j5Rbelu4yQ2EXBXkmVkSDJjpCJh5RlhJCvd61AmI/ZjqOqo10vQnmzZ1ZSM8v56wsltT3LYq6jtiSbeKe+lBo10ZmFfMFBYkiKiQwsG6O07tEi7DthnwUxxxDDlyODNHcFawchj+TbJuezHKGJ/EuZpyBjLkNGYeGEl0lXBMbLWABUU5N68OQHUqoQqaFdHCLYhmP/IQIRQaHJF41kHfVP4dJeDaovBgznjQ4j8C8uHe0USdWWMlZcS+v8K/q1Whb/HviDYU11whuHvWgcJGIR4HRDDAbD85xveDHVRy8vv6QIghT
 vX8vg5OE
 JERMUD/I2hDC6nF89keK4LzqNTlc5ZJRUsR/mC7h2VqFGa/ZjujjMZzPGlFxqE+Mif5lmDLhgr3hwq8iYwvaHj5xMA0gDGrsroUO6wRvWFlm0dd67DVp2FUfI8cCzSBKX+ohXcq0z71OW3UB3GMulp/iTfXx7DWTaxTgtsieKEKrfo1YblYAREnVzFsN0EUm0wCTD3qIpLupPggXNHhwnfIVkVZj7wb4UNqvRD8qoJyITXC4l/g1MuaBMxGx/URMR1gCbCJHgK4C6YzFDgZzQbE3QL1udcRmvusYOVLabuuEeNDTGId1MfSP+nmHUrCaHUMd8En7Hswnpx+uhpvodm0tJu/GH4AeMHCzDpvvaXs3BPUYxnhdEOHoneaZsBLgo5ktdqSyEJNlvQElJGikk8kQWYsgleBpZLV0P9ouDhH82ABZhmYlI/2qi/FChDtzjuX/0K42TGYJPvuJj+tnqVl1sulraYzReYSOWMuOqehYY9CFbgnJIBNEYJvvQlTegWjZCoulkqyM5Y7NHkSVqw6glU/99FJWjmKGiwc97z1uYZEe1zobB2+aoy2n83JCxjmHupRFLIZn2JdMlQIKvHZi8YLAht+1EH8fBv7ybhx0MSm22Cqfp+SFP1opvlSlPg1e6N5hHJyWWjEA=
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

Signed-off-by: Chris Down <chris@chrisdown.name>
---
 Documentation/ABI/testing/sysfs-kernel-liveupdate | 9 +++++++++
 Documentation/userspace-api/liveupdate.rst        | 2 ++
 kernel/liveupdate/luo_core.c                      | 5 +++++
 kernel/liveupdate/luo_internal.h                  | 2 ++
 kernel/liveupdate/luo_sysfs.c                     | 8 ++++++++
 5 files changed, 26 insertions(+)

diff --git a/Documentation/ABI/testing/sysfs-kernel-liveupdate b/Documentation/ABI/testing/sysfs-kernel-liveupdate
index 886e8a8e155c..938a90e634f9 100644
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
index 3519ee3fa201..bd1a7793e86c 100644
--- a/kernel/liveupdate/luo_core.c
+++ b/kernel/liveupdate/luo_core.c
@@ -207,6 +207,11 @@ static int __init luo_late_startup(void)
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
index 41bc1a312d8e..53a65adca8eb 100644
--- a/kernel/liveupdate/luo_internal.h
+++ b/kernel/liveupdate/luo_internal.h
@@ -117,6 +117,8 @@ struct luo_incoming_stats {
 
 extern struct luo_incoming_stats luo_incoming_stats;
 
+u64 luo_liveupdate_num(void);
+
 static inline struct liveupdate_session *luo_session_from_file_set(struct luo_file_set *file_set)
 {
 	struct luo_session *session;
diff --git a/kernel/liveupdate/luo_sysfs.c b/kernel/liveupdate/luo_sysfs.c
index e64c9993d8cc..427899dfeb70 100644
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
2.56.1


