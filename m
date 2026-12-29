Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 83F3E606A6B4
	for <linux-mm@archiver.kernel.org>; Tue, 29 Dec 2026 16:20:48 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=chrisdown.name header.i=@chrisdown.name header.a=rsa-sha256 header.s=google header.b=CyHxt0+z
Received: by kanga.kvack.org (Postfix)
	id E96726B05B6; Tue, 29 Dec 2026 11:20:46 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id E46476B05B7; Tue, 29 Dec 2026 11:20:46 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id D0DF16B05B8; Tue, 29 Dec 2026 11:20:46 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0016.hostedemail.com [216.40.44.16])
	by kanga.kvack.org (Postfix) with ESMTP id A07F66B05B6
	for <linux-mm@kvack.org>; Tue, 29 Dec 2026 11:20:46 -0500 (EST)
Received: from smtpin10.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay06.hostedemail.com (Postfix) with ESMTP id 11A83A8703
	for <linux-mm@kvack.org>; Tue, 29 Dec 2026 16:20:46 +0000 (UTC)
X-FDA: 85597534092.10.49657BC
Received: from mail-wm1-f45.google.com (mail-wm1-f45.google.com [209.85.128.45])
	by imf28.hostedemail.com (Postfix) with ESMTP id 046F2C0008
	for <linux-mm@kvack.org>; Tue, 29 Dec 2026 16:20:43 +0000 (UTC)
Authentication-Results: imf28.hostedemail.com;
	dkim=pass header.d=chrisdown.name header.s=google header.b=CyHxt0+z;
	spf=pass (imf28.hostedemail.com: domain of chris@chrisdown.name designates 209.85.128.45 as permitted sender) smtp.mailfrom=chris@chrisdown.name;
	dmarc=pass (policy=quarantine) header.from=chrisdown.name
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1798561244;
	b=h11BjNSHnIXq9aES7I6cPhKCoOox4wG79tEDDBlWu4izzGDeZAq/CJXrT2WbZxvpqKZQdJ
	CIWOLTMDZNlv5ytOoasYNcz0IGZVwW8FjfQ0ZyV5YyqiKx6kMk0MEWaxJduw0rn604+v6K
	8l9oKmLbOk5KZbnitd4Qa6H2t1cE0r8=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1798561244;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=4iuGaXj0FiTQ4meTxZVowSUYAiVFNaPcD+mPvG3wnEE=;
	b=te5/zpWdFxfdJMCPzcrEP70NVATLIlO0woitInMEDlsJEbCo+YGgfz+v9vQ5W3/efWyfM9
	Qq8wHpxQPSuYYk4JzW1goVOefs7KPATMDXiqazjTs6f498PmTG1Rpol5DpXRUATgO2YzJg
	FTRS2oezKDBylhpRoXpPkhzIOBSP+YU=
ARC-Authentication-Results: i=1;
	imf28.hostedemail.com;
	dkim=pass header.d=chrisdown.name header.s=google header.b=CyHxt0+z;
	spf=pass (imf28.hostedemail.com: domain of chris@chrisdown.name designates 209.85.128.45 as permitted sender) smtp.mailfrom=chris@chrisdown.name;
	dmarc=pass (policy=quarantine) header.from=chrisdown.name
Received: by mail-wm1-f45.google.com with SMTP id 5b1f17b1804b1-4bf34cbec06so14281135e9.1
        for <linux-mm@kvack.org>; Tue, 29 Dec 2026 08:20:43 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=chrisdown.name; s=google; t=1798561243; x=1799166043; darn=kvack.org;
        h=user-agent:in-reply-to:content-disposition:content-type
         :mime-version:references:message-id:subject:cc:to:from:date:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=4iuGaXj0FiTQ4meTxZVowSUYAiVFNaPcD+mPvG3wnEE=;
        b=CyHxt0+zDt44ssHbwhcTeOEIO963J3a6e907VHpFDarnqQk1ByWADaEkfOpHQnka05
         nhl9uKUrcGi9hJpu6YYpTkV50l9eb22hpF886jnx5af1Zj0vNWQLtCTeVr3HlitF76LC
         gK5Co95M212IYuZTD32Ku84v+2UeUVFCaf08U=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798561243; x=1799166043;
        h=user-agent:in-reply-to:content-disposition:content-type
         :mime-version:references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=4iuGaXj0FiTQ4meTxZVowSUYAiVFNaPcD+mPvG3wnEE=;
        b=Qz2wU31Fp3lyk4qLiz4Fv746aYDZsqrw8gsrhw+MTWGKl+w3EUtgnoT8JpQT7QY5t1
         kLPQESMVXoP/9u53SMN57xne7w8wCYyzBfgl0BtK6Sejzq0tX+/0ls9IRJ4+5dqIa03a
         d7649EvrYJreAYzBxFh27etknrg9arbbtyo8AnwgWD4a7mGeoLLS7LfVEPcV8ciMHq0l
         K4rqtcEWigB+tgVGwfrWRZVqkUwX3QyIYOYHuaf2KLPzRNaF46EqaTvojeu3m2pt8oqY
         if06l7BrKqzYP/DkJGbG1SlaR2JjgKIBxO7b8CeMM/WsYjuPimAh8Z8kp1z+ie/7st+C
         rh5g==
X-Forwarded-Encrypted: i=1; AL+hErEmI6B9WkgEsFpyWjyDR7yvRM0xmeyvXHafQsWpNbIJ81ChhsCPAj52o6FaywxT36TTBjE2KUYKAw==@kvack.org
X-Gm-Message-State: AB4q+uGhCzS8ZOWhQlQonSX00PZYg0e0lB9v7gt/yhWovHaoPNrDRNhc
	jioNEoqQbRsKDGpIIh4KmTqMa+ORwz3tZ3QYXBZKVPBF8ebZ2KuDYB2I4Q3T3znxVPA=
X-Gm-Gg: AZFdTZcNEpZT8Fu1dsei7kqkcBMucKXpq4g6izB9fG5pAQ/bdFklh+SWnkZBhq11mLM
	QGdL5y9y6/2YN9j5pBtUEgqg6PuZNROahmbY6dStFnYMoNFM6zUSO13MZ3vO7di1mFdghMOJpZj
	LjicEP9T0UXuJTvp/QonrfVdpLwA4h2Yqf5i193VSJlxH4geDLaNDLYm1KEN95wOdChR3uXNfGK
	Wzj+Qf8/JydtA075zbnGXUEKVrgo9ZIzVvuy9mq4OugIREC4wz0PQoH8grp83PJeOgSChCS+h0c
	aGqn88JTHJ1iOCvUUKkvOhtGyfwde2iC7JpQYoHpkD+kvFAE27mCuP3pEkFuxaFYTJwXBAKGVXe
	byFrE7yy3n9ohTCBsXus94HaWCQtzXU6PhsLXiSldc2gKRr/oNquo+T3RPXKn2Gy7QVpmTceeSv
	qNNz/TqQSbPiehoY3eVyFS837CVAg7HBFgvAnUR5PxI1lR0haPJJ74BqAh4895LzIf3qDaJQMJ3
	YXkC+GwI/QuEsIYGTzoGy1vMyGa2UhYkZrgCQIcgg1WPoavK9S+Y4t9ZrBmG33ZeKeSY/3cgEM9
	OM6YxLTcjhy+7CyRsqtlRQ8iKCstVpQC+FHQdFkJP1IymuWnc0ZKe+UZG+d/hr+RKXKVthx0mX5
	X90YVlyT8ansWeJtRx5RVpMAk6qEZV1TuGh1T8W0tDk4HUkdAhhD8jItGnv/IPs9D+TU62wEmVL
	YsiJnWt9n4vEGB+6KdiALx5LMKaAjjYYpN2D/GeNiprHCb0ytSi7LdmWU4pNtRbAYqCS5iMCG9p
	XasSz4CWgAw
X-Received: by 2002:a05:600c:1987:b0:4bd:ccad:aecb with SMTP id 5b1f17b1804b1-4bdcf8c7071mr398632295e9.12.1798561242584;
        Tue, 29 Dec 2026 08:20:42 -0800 (PST)
Received: from chrisdown.name ([2600:1900:0:4a05::c00])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bdc96c7b69sm257035445e9.3.2026.12.29.08.20.38
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 29 Dec 2026 08:20:42 -0800 (PST)
Date: Tue, 29 Dec 2026 16:20:32 +0000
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
Subject: [PATCH v4 3/8] liveupdate: add sysfs counters for incoming sessions
 and files
Message-ID: <e6eb27a522ac3f88be1fb7818be7051acd961cb8.1798561164.git.chris@chrisdown.name>
References: <cover.1798561164.git.chris@chrisdown.name>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <cover.1798561164.git.chris@chrisdown.name>
User-Agent: Mutt/2.5 (7c45efdf) (2026-12-19)
X-Stat-Signature: bfasniz7ykz4b7kr9wiihs7xtje9qh3r
X-Rspam-User:
X-Spam-Status: No, score=-17.5 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_SANE_1 autolearn=ham autolearn_force=no
	version=4.0.1
X-Rspamd-Queue-Id: 046F2C0008
X-Rspamd-Server: rspam01
X-HE-Tag: 1798561243-274618
X-HE-Meta: U2FsdGVkX18TgMaFUXlL9K4PfWulN/KI9p7S4EOrkhwTUDE5rQa2kNls3EPu1KbjMi4To4uuzFqF3twUFfOyDqDGipBkI+Dg9DZ002rvWp09nhw0x4Mgs3aHGveR9kP448WFHbdw8wL9qOOuwxjdbn0nRMSIKXOP77Puq0WncBaAGAu+u+g3RBWUUmXHos1TumvNOXQzVZ5uf4+oy5jvFh7YkT5uTyGfzGE/uK/8yhD8ojuPEj0KVAtg9m9ynIbbEUnqn2K3Ro/v6KExwHLfMJHn22X1rgpUGqLrxcSTuIRLw+Q5OzsrSSez5PiaV2L6m9UdFnYyoa7/ngNXZ9QrTBNuAljS9ztYTdAhZr0ZNf5tndrrc6iOb/lWo95GUesCn8I0hpZrI/W+zgimvqJDgxgtbtZgNeEMZ0b+04sK9SUye0K9ma70VLw+3WmRdzF0p4XDvQKNg5n6j3OXH4992KG51CINbqOnf+4X7yngb7baW3O2/oTNVHBwc7CYWm0s/Ms2Xf/DCrp97UmfIsG41o8vbfys3WbVJXjU7fIxKEpZ3DLfeuiOq6NbjzKNoWv8dVdYxf0Ny4isZftQZwphRpaEAgG1V39Cg/6rk1UUGcpDmb1fowtD62NqniuYmHi1z52oJ0E6wrY98SXPCwidtTFgvdwgqas2/HT3wc4bS+Jsp9Rs95hW+M/bhyfy+dWx29FMfnY30D8jrvY74FomQI1C37kXQI2Hy/Teph/HoGfJ5mCy9gVS1XqDKL1J5uhozMCNludsBsBtEspJlPli/cnIdbw4lbomIIhiWjK3nkVIPZPBOvZsiJcXqO8nuEZ/MQhJ0tjfnTHy69saAb8R3duAYKZ9OdYUDb13vZ2SdqyggLTZA6qGDLZYlglwrxgjPq8fdyRyuW7KRI4nyYoRyBch/SHW6v63EQGqHGnzjo6H6+Jumpve87q9moKBVof5dBUd2h4fSgV2jiG5tUe
 w1kb2Zwb
 72+LoVCK5XOJkngo1ss/YyydZpPSIYWWPVBVjMiQSI32GbsaVxbXXAXJSTB9/ocTKjwTIU8mKpS1zZ/RSq7erS48mWKUztTQGGz4b10OeVGUflx+d5DEKraeI/JYOm25Gpwp48ZvB2vRZT5PpLO3rrpkd80FfeKPqJSl4uK7uKXoY6co0amSzYCgIAG93YDopWzGmz99ZQJP5YNNyvreHXYfxrD38Fb5VHvQ8QwmPn9RnDO8S2JPcAuEok44qslD3b4MCRSNb8LyVDyGqBWgW5h0moXJRd+12/SkSYGt/YuLOVmJEcAe/DFlzNhsVfPHy/Moct2c5J/bsBYLddOt/2PuFCbTYiIqIQ3Kdiij3OETBH9OhBqdD27zXCPmo27/Zlzd9fZqOv+EQIFmfp5hlAAYbwvemPLp19ld4dcFdRmYkjyJI5ZH5SeLqYDEPhWb7Blw1d6RijESFeVQZzmT0p7L9yVZnga8zcLcTAU2lmFvF32dlzro8zb6yWV1ukU3WEvhy+lWW1HWwZ4nvFB5BUyPEex5UmaRjdh6A0gcHsybH4rC4huMC3oT759z/dvmfbDYqJU+RDYkGhTFOrXlYb9kwieogagIQ4yin6TkV081juWMTsxzZwj2R+Np2n57aGIlgmyVskMDOm0KaGk6lnfhkQCSGxOoINTZgYAJ3haFATgay9iVCEJ6r9jpS98W529DUGAtmbEW8higX2Gh66RdyNSqtn124ztTk3GH+UoNQqFSF5jOwk+mpr4ZcbHTKwgd//57eXRr0eHTaKkZUNOP4YOvYzxH3w1wVckS4cs9VPyI=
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

sessions/count and files/count come from the metadata the previous
kernel handed over. They are counted once at boot, so a collector can
see what was handed over even if nothing ever opens /dev/liveupdate.

Signed-off-by: Chris Down <chris@chrisdown.name>
---
 .../ABI/testing/sysfs-kernel-liveupdate       | 25 +++++++-
 Documentation/userspace-api/liveupdate.rst    |  7 +++
 kernel/liveupdate/luo_file.c                  | 17 +++++-
 kernel/liveupdate/luo_internal.h              | 19 +++++-
 kernel/liveupdate/luo_session.c               |  8 +++
 kernel/liveupdate/luo_sysfs.c                 | 58 +++++++++++++++++++
 6 files changed, 130 insertions(+), 4 deletions(-)

diff --git a/Documentation/ABI/testing/sysfs-kernel-liveupdate b/Documentation/ABI/testing/sysfs-kernel-liveupdate
index 1e01b9daebb0..63ad884ab34f 100644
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
@@ -20,3 +20,26 @@ Description:	read only
 		- "failed": Deserialization failed. Opening /dev/liveupdate
 		  returns -EIO.
 Users:		system monitoring
+
+What:		/sys/kernel/liveupdate/incoming/sessions/count
+What:		/sys/kernel/liveupdate/incoming/files/count
+Date:		Dec 2026
+Contact:	liveupdate@lists.linux.dev
+Description:	read only
+		Number of sessions and number of files handed over by the
+		previous kernel, respectively, as recorded in the incoming
+		session metadata.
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
+		retrieve outcome, respectively. Each file is counted at most
+		once, when its retrieve outcome is recorded or at session
+		finish. Lookups of unknown tokens are not counted.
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
index 9bda37b0dc4f..5580b9295f88 100644
--- a/kernel/liveupdate/luo_file.c
+++ b/kernel/liveupdate/luo_file.c
@@ -110,6 +110,7 @@
 
 #define pr_fmt(fmt) KBUILD_MODNAME ": " fmt
 
+#include <linux/atomic.h>
 #include <linux/cleanup.h>
 #include <linux/compiler.h>
 #include <linux/err.h>
@@ -545,6 +546,16 @@ void luo_file_unfreeze(struct luo_file_set *file_set,
 	memset(file_set_ser, 0, sizeof(*file_set_ser));
 }
 
+/* Record the first retrieve result. A negative status is permanent. */
+static void luo_file_set_retrieve_status(struct luo_file *luo_file, int status)
+{
+	luo_file->retrieve_status = status;
+	if (status > 0)
+		atomic_long_inc(&luo_incoming.files.retrieved);
+	else
+		atomic_long_inc(&luo_incoming.files.failed);
+}
+
 /**
  * luo_retrieve_file - Restores a preserved file from a file_set by its token.
  * @file_set: The file_set from which to retrieve the file.
@@ -613,7 +624,7 @@ int luo_retrieve_file(struct luo_file_set *file_set, u64 token,
 	err = luo_file->fh->ops->retrieve(&args);
 	if (err) {
 		/* Keep the error code for later use. */
-		luo_file->retrieve_status = err;
+		luo_file_set_retrieve_status(luo_file, err);
 		return err;
 	}
 
@@ -627,7 +638,7 @@ int luo_retrieve_file(struct luo_file_set *file_set, u64 token,
 			  luo_file->file, GFP_KERNEL));
 
 	*filep = luo_file->file;
-	luo_file->retrieve_status = 1;
+	luo_file_set_retrieve_status(luo_file, 1);
 
 	return 0;
 }
@@ -724,6 +735,8 @@ int luo_file_finish(struct luo_file_set *file_set)
 					   struct luo_file, list);
 
 		luo_file_finish_one(file_set, luo_file);
+		if (!luo_file->retrieve_status)
+			atomic_long_inc(&luo_incoming.files.dropped);
 
 		if (luo_file->file) {
 			xa_erase(&luo_preserved_files,
diff --git a/kernel/liveupdate/luo_internal.h b/kernel/liveupdate/luo_internal.h
index 7022854febda..d25ea4be76b9 100644
--- a/kernel/liveupdate/luo_internal.h
+++ b/kernel/liveupdate/luo_internal.h
@@ -8,6 +8,7 @@
 #ifndef _LINUX_LUO_INTERNAL_H
 #define _LINUX_LUO_INTERNAL_H
 
+#include <linux/atomic.h>
 #include <linux/liveupdate.h>
 #include <linux/uaccess.h>
 #include <linux/kho/block.h>
@@ -92,11 +93,27 @@ enum luo_incoming_state {
 };
 
 /**
- * struct luo_incoming - Incoming session state
+ * struct luo_incoming - Incoming session state and counters
  * @state: Deserialization state.
+ * @sessions: Session counters.
+ * @sessions.count: Sessions handed over by the previous kernel.
+ * @files: File counters.
+ * @files.count: Files in those sessions.
+ * @files.retrieved: Files retrieved.
+ * @files.failed: Permanent retrieve failures.
+ * @files.dropped: Files discarded without a retrieve outcome.
  */
 struct luo_incoming {
 	enum luo_incoming_state state;
+	struct {
+		u64 count;
+	} sessions;
+	struct {
+		u64 count;
+		atomic_long_t retrieved;
+		atomic_long_t failed;
+		atomic_long_t dropped;
+	} files;
 };
 
 extern struct luo_incoming luo_incoming;
diff --git a/kernel/liveupdate/luo_session.c b/kernel/liveupdate/luo_session.c
index d4e895cdbae9..fb4fcde1d951 100644
--- a/kernel/liveupdate/luo_session.c
+++ b/kernel/liveupdate/luo_session.c
@@ -537,6 +537,8 @@ void __init luo_session_setup_outgoing(u64 *sessions_pa)
 int __init luo_session_setup_incoming(u64 sessions_pa)
 {
 	struct luo_session_header *sh = &luo_session_global.incoming;
+	struct luo_session_ser *ser;
+	struct kho_block_set_it it;
 	int err;
 
 	if (!sessions_pa)
@@ -546,6 +548,12 @@ int __init luo_session_setup_incoming(u64 sessions_pa)
 	if (err)
 		return err;
 
+	kho_block_set_it_init(&it, &sh->block_set);
+	while ((ser = kho_block_set_it_read_entry(&it))) {
+		luo_incoming.sessions.count++;
+		luo_incoming.files.count += ser->file_set_ser.count;
+	}
+
 	sh->active = true;
 	luo_incoming.state = LUO_INCOMING_PENDING;
 	return 0;
diff --git a/kernel/liveupdate/luo_sysfs.c b/kernel/liveupdate/luo_sysfs.c
index 87b423ac8c2b..ab3f0f84b49a 100644
--- a/kernel/liveupdate/luo_sysfs.c
+++ b/kernel/liveupdate/luo_sysfs.c
@@ -1,5 +1,6 @@
 // SPDX-License-Identifier: GPL-2.0-only
 
+#include <linux/atomic.h>
 #include <linux/errno.h>
 #include <linux/init.h>
 #include <linux/kobject.h>
@@ -31,8 +32,65 @@ static const struct attribute_group incoming_group = {
 	.attrs	= incoming_attrs,
 };
 
+static ssize_t sessions_count_show(struct kobject *kobj,
+				   struct kobj_attribute *attr, char *buf)
+{
+	return sysfs_emit(buf, "%llu\n", luo_incoming.sessions.count);
+}
+static struct kobj_attribute sessions_count_attr =
+	__ATTR(count, 0444, sessions_count_show, NULL);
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
+static ssize_t files_count_show(struct kobject *kobj,
+				struct kobj_attribute *attr, char *buf)
+{
+	return sysfs_emit(buf, "%llu\n", luo_incoming.files.count);
+}
+static struct kobj_attribute files_count_attr =
+	__ATTR(count, 0444, files_count_show, NULL);
+
+#define LUO_INCOMING_FILES_COUNTER(_name)				\
+static ssize_t files_##_name##_show(struct kobject *kobj,		\
+				    struct kobj_attribute *attr,	\
+				    char *buf)				\
+{									\
+	long val = atomic_long_read(&luo_incoming.files._name);		\
+									\
+	return sysfs_emit(buf, "%ld\n", val);				\
+}									\
+static struct kobj_attribute files_##_name##_attr =			\
+	__ATTR(_name, 0444, files_##_name##_show, NULL)
+
+LUO_INCOMING_FILES_COUNTER(retrieved);
+LUO_INCOMING_FILES_COUNTER(failed);
+LUO_INCOMING_FILES_COUNTER(dropped);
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
2.98.0


