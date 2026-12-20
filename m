Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 10523606A337
	for <linux-mm@archiver.kernel.org>; Sun, 20 Dec 2026 21:41:35 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=chrisdown.name header.i=@chrisdown.name header.a=rsa-sha256 header.s=google header.b=X0VbISEk
Received: by kanga.kvack.org (Postfix)
	id 6AFA16B05B2; Sun, 20 Dec 2026 16:41:27 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 6862E6B05B3; Sun, 20 Dec 2026 16:41:27 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 5761F6B05B4; Sun, 20 Dec 2026 16:41:27 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0017.hostedemail.com [216.40.44.17])
	by kanga.kvack.org (Postfix) with ESMTP id 25B386B05B2
	for <linux-mm@kvack.org>; Sun, 20 Dec 2026 16:41:27 -0500 (EST)
Received: from smtpin23.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay07.hostedemail.com (Postfix) with ESMTP id 6349716119D
	for <linux-mm@kvack.org>; Sun, 20 Dec 2026 21:41:26 +0000 (UTC)
X-FDA: 85565682972.23.8A474C6
Received: from mail-wr1-f48.google.com (mail-wr1-f48.google.com [209.85.221.48])
	by imf07.hostedemail.com (Postfix) with ESMTP id 85BB54000E
	for <linux-mm@kvack.org>; Sun, 20 Dec 2026 21:41:24 +0000 (UTC)
Authentication-Results: imf07.hostedemail.com;
	dkim=pass header.d=chrisdown.name header.s=google header.b=X0VbISEk;
	spf=pass (imf07.hostedemail.com: domain of chris@chrisdown.name designates 209.85.221.48 as permitted sender) smtp.mailfrom=chris@chrisdown.name;
	dmarc=pass (policy=quarantine) header.from=chrisdown.name
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1797802884;
	b=wPyNlcmblqHz6WNoo/iq5PtbbvdA4BnLOnPyu3H/owbB0ixWBQpGD/VD/gqYp+L3nr2pDY
	fDgjXrMs2T9e4MrN3/Bff/yf/Ptsk+SuCVGYvQ4BDzpZ7y0VHUTglIQjLtzQo+j4us0BDu
	xpgznK6Rkmc8XeymujMR436KVKEWWAg=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1797802884;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=yLOKrCkiet3ByMmR3/6EGMvjDQ4VB+XXK4qZYKRKoHg=;
	b=hXdfxtiQhcTf8uo5St6pIhrZywe9vAVafAMC5CiCT/lhyXPXAgIre+EF7KoB0jmCS6hqRg
	lWNFA6kYhcW0Neu7tRh8fIPvCYoS6c3EfZiRNvXiq7CHMbLEj50PUWaEcS7kZWxX1BaD9D
	/GF7VrZnCsdxHQxbOMvYMCVdwz4y6hU=
ARC-Authentication-Results: i=1;
	imf07.hostedemail.com;
	dkim=pass header.d=chrisdown.name header.s=google header.b=X0VbISEk;
	spf=pass (imf07.hostedemail.com: domain of chris@chrisdown.name designates 209.85.221.48 as permitted sender) smtp.mailfrom=chris@chrisdown.name;
	dmarc=pass (policy=quarantine) header.from=chrisdown.name
Received: by mail-wr1-f48.google.com with SMTP id ffacd0b85a97d-4ef78b685b8so751192f8f.3
        for <linux-mm@kvack.org>; Sun, 20 Dec 2026 13:41:24 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=chrisdown.name; s=google; t=1797802883; x=1798407683; darn=kvack.org;
        h=user-agent:in-reply-to:content-disposition:content-type
         :mime-version:references:message-id:subject:cc:to:from:date:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=yLOKrCkiet3ByMmR3/6EGMvjDQ4VB+XXK4qZYKRKoHg=;
        b=X0VbISEk9PVqP34VaOpENSF/6Yq+0j89CUs+62Tsgw7ViInptIAHcOG0ZYFKq05476
         +mRdt60x53WZ0KpBTsNSk0xrnnMNHbQZ8LMb19qGR4ZYMRGCSGHlWdFgpwHq0FhZuNPQ
         y2w+JNAnzhaWVUgqbtBUQW45wDmFeyp3jOIM0=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797802883; x=1798407683;
        h=user-agent:in-reply-to:content-disposition:content-type
         :mime-version:references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=yLOKrCkiet3ByMmR3/6EGMvjDQ4VB+XXK4qZYKRKoHg=;
        b=QogK3HNdv92e/ssjZ10XWXtAFXkFYPjn352gaPcsqMR3qOpfNhfFGMeBJ4zoQb0DZz
         hrCk4rF4b9O6OdhSBaNeycrkU5IC47oCH9gvdr+SFRx+LBlrJ5MxZ3vYEgLbFiv/yT5r
         Rn4BDjCBsCNIUjMM07OWu0y5LVNz9G94fji7FYK+yGxDYrpmfn4tEdnNt3Q2lkrjLaVV
         cCyFzehNxSYWclToi9DYgENXloGqh5QmfLno+iRSl2VrqKBSqkPaPJrWBDwVCDsmuvXi
         PB3t4/Mgf5oDqdz9A1W0igXyAYQ2RCgsf5f8cRypVIlONKTFuduPmO6NwRifTeBvbr/C
         I/FA==
X-Forwarded-Encrypted: i=1; AL+hErG3W3and8+LoF01YYoJxjFEro3IBXBUbepthkK+auNqvvFNUIQgCDYeOxKZXp2p7W383X+IJfFM2g==@kvack.org
X-Gm-Message-State: AB4q+uH2sieaEaFzLWNhWQoRaDVXum0ALZilweNw7UW/7oGQZ0mQ3qRp
	bek8F5asPgbX9i3k5vwFyB0Zc6nhJCWuDveDNLBsz1rNHUOSrGcpNzJQNwAbzduuM2o=
X-Gm-Gg: AZFdTZexOyH4i1NiZ0yoZv0dZCbHwqK+GL7Xx0QQz0ETzR6aqlvrIZy3ErP2yXDZlDE
	CgeZ/PUgUUwtm+aVXx4U2L00TZlK5Z6rN/92m8zSToneEOTPWb7Xr92i12Jd4aAUEwio9b2Y2ck
	+dPNrib4Gz5SkX6J/eOnCamZZO+fet6QnGKrEsJvIV03G23rcIp3HusEVe2tKfnLnGKzSiTDT06
	by6q+dZJTxv6THBTht2grZ+UCtPPzGIh/kVMSdpeoeCTu9pKhg5lq6CR+RrhMxt1x9ZiKrBXced
	OLJaLL+cmDj718SwpXNIfcr6tRIZA8vBQCG2B8/xIzv1wvs91rgHxeBuUOYOgD+PuIy1KJhcinU
	LS8FJ9EU/9HZ7H459heeOAIOJZtNySFWMnzvJISFy956YDSRQUOPIOfrxBAvhOPN+qxq0hP38d4
	RnPnuRX71AgL66utDxSW428LiZ2vFqzDGPi+BPt/EN1qF1vWhrhs55M7Ii7FAn4W2eqAvTXPDlT
	egMsEwYANj6LaPLB7lX2H8UZRLCiVBbp4W1f5JIqXmPf/fufVpudQXlsYUHeMH2S57Qjn4WnjqL
	mKXFBrjHo61n7xnwKKuUKb7HaPvtXdn6XRfIj80gFZrfVH6BT/UPjVbO+NQFxirFNaiQR43yzAD
	dfoPTfMm78bV5r6W/3rcvRdwqAzTjthTvqrM7MetId2nju3t8iOEmIuM1bPOC7l5mrOlkfBwLga
	bEtJFq7G6joGTSSjaa7RM4f2+jjF5y9nkkw4FvueUYQG44HcXco/OwT7rVwXZQZutg0sdbW/oDx
	2UjJtNLICXvBgjvYvHNE8Xcs6Dy7cLu90p9mxYKGvo=
X-Received: by 2002:a05:6000:2313:b0:48e:3ebc:d242 with SMTP id ffacd0b85a97d-4eee1dc6be6mr11260398f8f.37.1797802883263;
        Sun, 20 Dec 2026 13:41:23 -0800 (PST)
Received: from chrisdown.name (82-69-42-66.dsl.in-addr.zen.co.uk. [82.69.42.66])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4efcbdb135asm4150785f8f.7.2026.12.20.13.41.20
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 20 Dec 2026 13:41:21 -0800 (PST)
Date: Sun, 20 Dec 2026 13:41:19 -0800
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
Subject: [PATCH v3 2/8] liveupdate: expose incoming session state in sysfs
Message-ID: <5f91ff4300bb8c7edacabcd5e19ae727aef5896f.1797802756.git.chris@chrisdown.name>
References: <cover.1797802756.git.chris@chrisdown.name>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <cover.1797802756.git.chris@chrisdown.name>
User-Agent: Mutt/2.5 (7c45efdf) (2026-12-19)
X-Rspamd-Server: rspam05
X-Rspamd-Queue-Id: 85BB54000E
X-Rspam-User:
X-Stat-Signature: a8eka94ec1dnuq1ustiznfxngkkxjgos
X-Spam-Status: No, score=-22.5 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,
	MENTIONS_GIT_HOSTING,SPF_HELO_PASS,SPF_PASS,USER_AGENT_SANE_1
	autolearn=ham autolearn_force=no version=4.0.1
X-HE-Tag: 1797802884-590927
X-HE-Meta: U2FsdGVkX1/Y/hBEk57U2d2YNIfiEVs/dp5K7/El7vJrBVWMWe0iyx4tWzN2jkqBg21h/HrX3J8Rl2HmMuagpWEXvFxWJn9A4MpRtcNytgc6haB6zNixA47EZ7HtR2nzNoxcT58kiF6T4mdkmm7+2+BFFcvIOhaOVvgfhTxVEFjQLAvkROJr64k4sDzMPhC+WGV+qoz9zfYADqiaoovTC/Ko3K/pd+f636FVwoDlXch8qGB7TeHVuv1/3X1EEi5B6diEMsPy2GTO9aRtPye1Uy6mx+zc3j2u8ipNAEkMIo9/zSd4DobsSI4XbCwzxwz1/8Fu+laem0l5q6upP/cUGj1qfVv7n/GmodYVA1oC5gVEEWY/2ivflZpotoHjmfJUgcstbhHHfoZmfAE8aoCEq4foTTPfYOe2KQAIEbkcr7ttsi5CAWInFpbT8k2zK3dPrlqPHnxqNIHatNLL0vTdYc2bhNSXCRN6npBQOxo/nfe3YE/KtFdnd0eD5KjiKBepsjOFlapLmdCOMAbObk4kUvwf7ThhbqG6LQFqtvxOH8pUZU1WiWf+zrp4LSF6TBxz8PbmGeYRE3fTLXHeJ5vjhBLwgzCVR/YxdDXiURPPI+bgGd0QglhSIpvMSuilpTUpsqnUqOUlk/LsECqkFpkwKkEZKL0zin7UbHN4qX3Z4JJN3AjAhEyyUMn5MWbu0xs46uteeBSU1uo6la2lUuVp0n4AFd9ReUDS0vNqW1YNeA2PU5N/SaeId589VwwB5LL1Ndi80iBzmz6IU0y7vawgeRHBOCPlayYZNFKXd/wZVm5meaWmJyXAajk7ADiGncT7YjoZGXMZiUsZLwyJTSq99F7ORZ6MOIszeYilLLSPJxquoD3a9Exh3+os8K/irggAYbkSvfKEg0MYZErNxiAyvHnmMLFbgGdS5wYzMochzSt+TusHjsaQ+bh/mUuVKcnUPC4tXkb7KL8fEClfsIZ
 2dS8zupU
 o0GMXGiFJrB4emRFNWxS/0w/xk1WUmPKwWFb/qX4P3LOT6Eth/4wJOjNv67Rx6sgtvOmIvinrtqhQcQZKuZuWy7haC97wa+U1WnVggA+0Fv9LnPGdMAS5LV47lQ/IxtmIWujz6ZlZbk6HvG+ehpUKHFq/6gP5Zme32o1Ns/xKMxPd44c9uWODXI5H6lvRBmMXad/1+6CMhjlPPwohGqimZBsDALwHisn1WgupZKNcq21s9FYIO5H16WIQkdQ/daXvVKfPxvYFPKSJBGxhTttRevGHYaXdJJhupqCzQyX3z7a41GVk7A5t9G9WaCuRuVy1Zvcj3+qKUG1n6WqT/mxfLLH4nAWmiKAQIWjPKxlEFM4Krp9rpVZhWAg7Aq1y4rxm3SniojNWBFxn5hH26tk9Nkxp7xPtKYUQka7dvUfZK9D10kglpF8RskbIEkeSFAdswLRgr0NcA4hZ4srVo6e6eRfmPFPTr/G7+uJ1BISwoipWH9p3CzK1KOwkCYEkzXKqwzThfCPJU480zAg86TsA4w1ZuzGcrlfGhNY6lawSiEIOer4I3bFntT+ikUq5gYaOIYrBUu+gk0XQM+7O2xyO9NP52gaVnUQg/g/xnV5c9w0ixerXQX2yB2s5Vt6L7MeLPF4eAZDZC1YzMDasaCoIxre+xojWb9X9SYfqIhFuTuZAlk2QBPvrXzAcDSjG9NHUQHPVPPWefGkJQ83Ps1ziNsdi9ixPUrSdqdcv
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
 .../ABI/testing/sysfs-kernel-liveupdate       | 22 ++++++
 MAINTAINERS                                   |  1 +
 kernel/liveupdate/Makefile                    |  3 +-
 kernel/liveupdate/luo_core.c                  |  2 +
 kernel/liveupdate/luo_internal.h              | 24 +++++++
 kernel/liveupdate/luo_session.c               |  3 +
 kernel/liveupdate/luo_sysfs.c                 | 69 +++++++++++++++++++
 7 files changed, 123 insertions(+), 1 deletion(-)
 create mode 100644 Documentation/ABI/testing/sysfs-kernel-liveupdate
 create mode 100644 kernel/liveupdate/luo_sysfs.c

diff --git a/Documentation/ABI/testing/sysfs-kernel-liveupdate b/Documentation/ABI/testing/sysfs-kernel-liveupdate
new file mode 100644
index 000000000000..928459c95d81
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
+		"none"          No sessions were handed over.
+		"pending"       Deserialization has not finished. It
+		                starts on the first open of /dev/liveupdate.
+		"deserialized"  The sessions can be retrieved.
+		"failed"        Deserialization failed. Opening
+		                /dev/liveupdate returns -EIO.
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
index b73e19587f7f..1db58ff72bfb 100644
--- a/kernel/liveupdate/Makefile
+++ b/kernel/liveupdate/Makefile
@@ -12,6 +12,7 @@ luo-y :=								\
 		luo_core.o						\
 		luo_file.o						\
 		luo_flb.o						\
-		luo_session.o
+		luo_session.o						\
+		luo_sysfs.o
 
 obj-$(CONFIG_LIVEUPDATE)		+= luo.o
diff --git a/kernel/liveupdate/luo_core.c b/kernel/liveupdate/luo_core.c
index 34422b81beaf..3519ee3fa201 100644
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
diff --git a/kernel/liveupdate/luo_internal.h b/kernel/liveupdate/luo_internal.h
index 6c034be2d390..964261c55975 100644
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
+ * struct luo_incoming_stats - Incoming session state
+ * @state: Deserialization state.
+ */
+struct luo_incoming_stats {
+	enum luo_incoming_state state;
+};
+
+extern struct luo_incoming_stats luo_incoming_stats;
+
 static inline struct liveupdate_session *luo_session_from_file_set(struct luo_file_set *file_set)
 {
 	struct luo_session *session;
diff --git a/kernel/liveupdate/luo_session.c b/kernel/liveupdate/luo_session.c
index 6ea2d3d36f70..382177c1bc04 100644
--- a/kernel/liveupdate/luo_session.c
+++ b/kernel/liveupdate/luo_session.c
@@ -547,6 +547,7 @@ int __init luo_session_setup_incoming(u64 sessions_pa)
 		return err;
 
 	sh->active = true;
+	luo_incoming_stats.state = LUO_INCOMING_PENDING;
 	return 0;
 }
 
@@ -624,12 +625,14 @@ int luo_session_deserialize(void)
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
 
diff --git a/kernel/liveupdate/luo_sysfs.c b/kernel/liveupdate/luo_sysfs.c
new file mode 100644
index 000000000000..7774e46de79d
--- /dev/null
+++ b/kernel/liveupdate/luo_sysfs.c
@@ -0,0 +1,69 @@
+// SPDX-License-Identifier: GPL-2.0-only
+
+#include <linux/init.h>
+#include <linux/kobject.h>
+#include <linux/liveupdate.h>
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
+	enum luo_incoming_state state = READ_ONCE(luo_incoming_stats.state);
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
+static int __init luo_sysfs_init(void)
+{
+	struct kobject *luo_kobj, *incoming_kobj;
+	int err;
+
+	if (!liveupdate_enabled())
+		return 0;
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
+late_initcall(luo_sysfs_init);
-- 
2.56.1


