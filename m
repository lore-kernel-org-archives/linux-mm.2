Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 47CE2606A32D
	for <linux-mm@archiver.kernel.org>; Fri, 18 Dec 2026 12:00:23 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=armoriq-io.20260707.gappssmtp.com header.i=@armoriq-io.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=Ez43RjQW
Received: by kanga.kvack.org (Postfix)
	id 280536B05EE; Fri, 18 Dec 2026 07:00:22 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 1E28F6B05F0; Fri, 18 Dec 2026 07:00:22 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 0AA166B05F1; Fri, 18 Dec 2026 07:00:22 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0016.hostedemail.com [216.40.44.16])
	by kanga.kvack.org (Postfix) with ESMTP id D287C6B05EE
	for <linux-mm@kvack.org>; Fri, 18 Dec 2026 07:00:21 -0500 (EST)
Received: from smtpin19.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay06.hostedemail.com (Postfix) with ESMTP id 568B5A83C2
	for <linux-mm@kvack.org>; Fri, 18 Dec 2026 12:00:21 +0000 (UTC)
X-FDA: 85556961042.19.AEAB8AA
Received: from mail-dy1-f178.google.com (mail-dy1-f178.google.com [74.125.82.178])
	by imf25.hostedemail.com (Postfix) with ESMTP id 67428A0023
	for <linux-mm@kvack.org>; Fri, 18 Dec 2026 12:00:19 +0000 (UTC)
Authentication-Results: imf25.hostedemail.com;
	dkim=pass header.d=armoriq-io.20260707.gappssmtp.com header.s=20260707 header.b=Ez43RjQW;
	dmarc=none;
	spf=pass (imf25.hostedemail.com: domain of harisudhan@armoriq.io designates 74.125.82.178 as permitted sender) smtp.mailfrom=harisudhan@armoriq.io
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1797595219;
	b=j0DcgCwvEaoXLnyutQAfiX0I3eiMStv8VLub8goEOlo8qTfOP130ONRZ2fFuaga9iyCOyP
	UVTBjJe1dPVfmyQAqGNDKkrqskeJwaDBXsNfgXRNxSiPWaCNgVbbq6jUJLaD6CYissKud2
	4g1hjw2xV7hmW2v4UWcecM+npmLuNJg=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1797595219;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=ZG6dMH9M1xr5BizxPYw0XWI2A1la2OQ55Ivi+00UZBs=;
	b=Pv1/DAgIz2+UxQl+QA4TlEQmwZ0Lm4GunjnQ6nR6wySbIBQ+xlsDqnD1Optiq6MaXlwpY4
	twT3UThNDin8KiX5frxeRy1ET4BQp8MEjdc5nREumtwPSC4TsF1qr9Pp83zJck6MS0Au48
	cHaeJDwQHgvPQoMnewpD1rs73fz/0Lo=
ARC-Authentication-Results: i=1;
	imf25.hostedemail.com;
	dkim=pass header.d=armoriq-io.20260707.gappssmtp.com header.s=20260707 header.b=Ez43RjQW;
	dmarc=none;
	spf=pass (imf25.hostedemail.com: domain of harisudhan@armoriq.io designates 74.125.82.178 as permitted sender) smtp.mailfrom=harisudhan@armoriq.io
Received: by mail-dy1-f178.google.com with SMTP id 5a478bee46e88-38a4e434818so542700eec.0
        for <linux-mm@kvack.org>; Fri, 18 Dec 2026 04:00:19 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=armoriq-io.20260707.gappssmtp.com; s=20260707; t=1797595218; x=1798200018; darn=kvack.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=ZG6dMH9M1xr5BizxPYw0XWI2A1la2OQ55Ivi+00UZBs=;
        b=Ez43RjQWnVbVwOIK6HcQDITdsZHu9iGAQ5x8t9fgsxMLIx4oXC8xToQUjq5y692p1+
         3L/iYycQRj4WlcGs4UjhNjRgoQGooPqpDqQyYOYxf5JI2O9heW380Y3Sr1NULkdfj+T+
         IU4jpfIJiuvnBvWDSpRVkZpE/b/WCvMHBCGlfna2SdL3SrV/MdZ9KCoAasZ8vLJ8ePFO
         IpDFvF7rngYgA+Ng24W7AQIZLBp1rT3KKj7lnRI5qIgKht7aUT+VGDF/hZEm04+byis8
         OP25zuKKb85pnuKJT7PpV+Jecxv9iqQ74qhzJu/fhv3JQi6oodkcejrbFGCSvtcWlhQg
         xAMQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797595218; x=1798200018;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=ZG6dMH9M1xr5BizxPYw0XWI2A1la2OQ55Ivi+00UZBs=;
        b=neDzGrE87Tyfk8Hn2Pju13+u8/gro7GcudCkKfHEoXIKmVMTj+6lVeQudA+nOd1eIS
         TxW9gmkr4eqUYGR9EgXGVNPJ/MqXJAkOsKH6HfSEKSCZ02troZNlqgiQrK00ItHBZWWK
         dxtMFrR2yvgbvBHXnixgT1WGk3I8Y0HfnzMalWfGNeHXRk2GKEB6wyEFrxHnrT3ut9CF
         RzusfjczOi+t0vg3BcefBRirYLttBe94J0wIlJ3YYTRyUSya9HpOEUPJsHyUmOb1o5Ch
         5+Ot6cctKY8vjqDamouCNia77y2cavCQet/c62t/v7rjNUQUs7e2Jkog6wo6iEYsgbIt
         Jarw==
X-Forwarded-Encrypted: i=1; AL+hErEqIB0Frr6d7NQsmdCt6HCvS6C8HF0tSPX0811MIRRzCUv6JVyS3f52WDQmBt9CRh8/s0rVSfHMOQ==@kvack.org
X-Gm-Message-State: AB4q+uEa0qaOaHlYRMV1S2nrCw+QVwqAlZn/WZDsTwOQiCKYKmtdIWms
	PqllELSvp0BGP5+hHOmTJEySUs8UnH4IM6dDoMhnTL40IsVzoiisda2ocS9CgHZsTM95
X-Gm-Gg: AZFdTZe+OZzWquDXZBljkpjQRZDir5VQtPlaiz0871qfzTRdxigCIGLkVlHFmSlrDVK
	8aOXeErVlb6uJ3F2zDzoDJvFPY/PwOWwjt4C/rgGfalTV1UkDS9KNDWBVQvkEZCtwbyBr9C+uT0
	HhPodmSlyzqd0g7SMahtboWHhTZ7744V/H+Njl+8emDseXjVQnhX2zpyn9rdqR/W2jvTEoJvWUk
	bhDrweOvf/Gf3EkufoLGUiU23hnFxEEiPrlWd/Ao4VphGML1NUn1mTyfNH7Nc7j/RPRdaXRIH9J
	kL+GcSauTeZLGG1OGyrkJEp6eZfAeCMFei3MuhDt9XbDsfGvB3d4UOHD1xINlNeJhXg490LGPhB
	GXl9/kF84dmPBFQ8UBSfaHxGhB/7lH2PYJqwKjnXznFtn1elzSpDAcI7vehZBa2uNLW7ikUC5sA
	yyYfJIz2kSBt3sJ58J95W5hbAl7c+N2RI9314FqybM6Gxi9tJOoVtIGxHbZ8skKe35kRDXwyhVC
	ecAICL1PdY+b81enACQmIo9NyxT1N1ctvdAtValbE5VFFkUBA31pH3wk53XExHhQUuOyvmcNrAQ
	AtnLs0rZUUeXhxIncN+f6+QV9nYqCqEubMLNkRTQa0Y37Ao9jQhIYxNQ+NUpZxt04fgPz8DBX8+
	tyxUbIjM4pAlKH+SaUvcQ6IKXoKy3qmeUHph3wlWbfAXXbuaK2pZSHTiJanuMh/a7HvAiaEbLAD
	R0QDawoHc/6XRMr6VeqKwTCNmMoAfD4D/QbRhGJGrgSLDoXhPnKHYB4IwE
X-Received: by 2002:a05:7300:430c:b0:36d:be15:2dd6 with SMTP id 5a478bee46e88-38a72629b99mr7462617eec.11.1797595215957;
        Fri, 18 Dec 2026 04:00:15 -0800 (PST)
Received: from localhost.localdomain ([2409:40f4:404a:aad2:c1ea:adf2:e4c7:32ea])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38a619ea61esm26496707eec.2.2026.12.18.04.00.04
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Fri, 18 Dec 2026 04:00:15 -0800 (PST)
From: "HARIHARA SUDHAN. R" <harisudhan@armoriq.io>
To: bpf@vger.kernel.org,
	linux-doc@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	linux-mm@kvack.org,
	linux-security-module@vger.kernel.org
Cc: "HARIHARA SUDHAN. R" <harisudhan@armoriq.io>,
	"Liam R. Howlett" <liam@infradead.org>,
	"Serge E. Hallyn" <serge@hallyn.com>,
	Andrew Morton <akpm@linux-foundation.org>,
	Ben Segall <bsegall@google.com>,
	David Hildenbrand <david@kernel.org>,
	Dietmar Eggemann <dietmar.eggemann@arm.com>,
	Ingo Molnar <mingo@redhat.com>,
	James Morris <jmorris@namei.org>,
	Jonathan Corbet <corbet@lwn.net>,
	Juri Lelli <juri.lelli@redhat.com>,
	K Prateek Nayak <kprateek.nayak@amd.com>,
	Kees Cook <kees@kernel.org>,
	Ketan Bhardwaj <ketan@armoriq.io>,
	Lorenzo Stoakes <ljs@kernel.org>,
	Mel Gorman <mgorman@suse.de>,
	Michal Hocko <mhocko@suse.com>,
	Mike Rapoport <rppt@kernel.org>,
	Paul Moore <paul@paul-moore.com>,
	Peter Zijlstra <peterz@infradead.org>,
	Randy Dunlap <rdunlap@infradead.org>,
	Shuah Khan <skhan@linuxfoundation.org>,
	Steven Rostedt <rostedt@goodmis.org>,
	Suren Baghdasaryan <surenb@google.com>,
	Valentin Schneider <vschneid@redhat.com>,
	Vincent Guittot <vincent.guittot@linaro.org>,
	Vlastimil Babka <vbabka@kernel.org>
Subject: [RFC PATCH v5 1/6] docs: security: Describe the Kernel Assurance Plane design
Date: Fri, 18 Dec 2026 17:29:42 +0530
Message-ID: <20261218115947.11385-2-harisudhan@armoriq.io>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261218115947.11385-1-harisudhan@armoriq.io>
References: <20261218115947.11385-1-harisudhan@armoriq.io>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Rspamd-Server: rspam04
X-Rspam-User:
X-Rspamd-Queue-Id: 67428A0023
X-Stat-Signature: mmkmhiors3u9hhnb96ofqafycdyibky9
X-Spam-Status: No, score=-17.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,
	USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-HE-Tag: 1797595219-92815
X-HE-Meta: U2FsdGVkX18T/r78Mfg0JYSwYVUP5viX53fqc2kFBfRJ0dzHyr5D0Al35XgtOUNC5ZEwwWJ2pq44CzNTc5OxRvotZxYqYB0L+LKGaRqwerqlr/VI+tlVe6uY1J91WHblw1ZghFBp96Nl4uOzHx4sYdeKoS0zgY4o2lqJgFwmk31KQo+RGpmPYY4ZaHnP1SN/xdbJCx9EyVPuoPpgrgRLpvspdVJ3viqZaMEwZD2CtpFzA7Ez7/DbS2dnStbwtc9UbOP3c8sSKnozdCMO1JULvIDfDp28pkms2ffUyWesrs+VqyFywcH190jlwh0c7POCF2IxEvPFuU4xRW84tkNHbKCrqUCEbgsO1CPPaDlmGIae30voGzuOLKibK7SX4VV34ZHzWpViHwAVLNE2mCkYhsNBHbjTqyImQgMYIcfW0XkoLv9HcHbVh/jcwtzxTXCxF6cMC9aBkJnAj1dxK6KGQZ+G4Q5/5EeWPSeP/R2XNmxmMxZ2Wu4Qv912KJs8HpE0OLXqn/Ba9rdxwzcvqnMAaJDejzztsKRtKz5aI3TwYZ3hPJ2Frkq62gYxYN23FoQvAJp9PSFTscUgObVC1M7PNmAlGEUiDxfJId2GPc4GW1U5paqnYw3e1F4TBwxJTRZzCB7ZJ2Dvk04vTZt8A0deyiT5T2PCasahiIMIOiiBZ7nDN4ZeJBr9AJdcZgDaHx+6YHSd3cwiyN+NsPky8QbwgdqmSFPdLhlx/ablwBZGDvgfSH/vG76rgxnCeiPM3/5d9gmVmFyXGkrM6QTdESCowiFPuc2v2zz+rwVssPDerfBEZMQ9yQar43LxgPCb02HG6vnShTdy+Uv7k5tbXSgnHLKrIFHx2u9cgsbedw6c8HUIx65bwFu94OO9A5+Nd84bbKqyzIW5dV95LNMVJGhP4QA7kOsu9o3W469/QxxOUBGc/AYPcPTtAHvXC1/osjYapyzYhpLAx9Y1ZznGZun
 MLQr/euS
 pTYCsg6+2UK+K+aqpNSlXB4m8b5EHjwqtDpku9ovVOXa2MgByzA+EaMHfgVq2ZuQKSTwaIQM7y9GtMtu1VCrmcT4yvn6e59Mk9YyuBA/XR0eMGFqO5ZTYb61XPwMQJCL42hceibhiH93EAaHkkTN4nUyjb1+xtp5R9SI66QK3EdzChJoK5t/2WvNMkFHBlvA/9PIKOasDJyjq3mWneQdOcCYdOm3QRgDX07Usco3VNPpQSh1b8RTCBQmPUCEHS+0BHRMq8A1e/0ywRXUYefHdDtPi5cZ34pDqVLHK4f5zJLA0EWuGHfcYtx4cxnuf2dXD0Al13YQKbIFGzAKrSijFJKcY6oRL7j3vS6nxQ9uow0j9pwOJF3c7ZARYm52dUarRa+QYB0h8uC1zyKTWkHGrRaUYvX0npZmfpvoZ/bLSjosyuKwp56ckrDLxN0mEI36xdyAAPkW7cF4eFzKWag6roKO679+dVrE5EWQfW4YzbRFCTrwNd1Bu+n4+P6idUm02IFVJ3rb7+g0l+7JLc47f69dbUoEXLL7jdsc8OyIsDpSVgN7H7JR+4/nhacO8dVNI09h7NDzB9qUPcHJ4wexeie/Hli7nVWPamPZ9OP5NCeTzGHoEmH+LS4Ru6CxNUiHhnJ6/dMJi/Lv8Czo=
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Describe the Kernel Assurance Plane (KAP) design.

Agents and other long-running tasks act on behalf of an objective that a
user approved. Linux decides whether a task may perform an operation,
but not whether the operation still belongs to that objective. Seccomp,
LSM profiles, namespaces and cgroups cannot hold several objectives apart
inside one environment, or revoke one objective's authority while its
task runs.

KAP introduces objective-scoped authority as a kernel subsystem. The
document covers Intent Lineage Groups, the authority model and the
control plane under /sys/kernel/security/kap, where igroups are created
with mkdir as cgroups are. For each design decision it lists the
alternatives considered, and it ends with the questions on which
maintainer feedback is wanted.

Assisted-by: Claude
Co-developed-by: Ketan Bhardwaj <ketan@armoriq.io>
Signed-off-by: Ketan Bhardwaj <ketan@armoriq.io>
Signed-off-by: HARIHARA SUDHAN. R <harisudhan@armoriq.io>
---
 Documentation/ABI/testing/securityfs-kap | 111 ++++++++
 Documentation/security/index.rst         |   1 +
 Documentation/security/kap.rst           | 341 +++++++++++++++++++++++
 3 files changed, 453 insertions(+)
 create mode 100644 Documentation/ABI/testing/securityfs-kap
 create mode 100644 Documentation/security/kap.rst

diff --git a/Documentation/ABI/testing/securityfs-kap b/Documentation/ABI/testing/securityfs-kap
new file mode 100644
index 000000000..066de0b9d
--- /dev/null
+++ b/Documentation/ABI/testing/securityfs-kap
@@ -0,0 +1,111 @@
+What:		/sys/kernel/security/kap/
+Date:		October 2026
+KernelVersion:	RFC
+Contact:	Ketan Bhardwaj <ketan@armoriq.io>
+Description:
+		Kernel Assurance Plane control directory in securityfs.
+		The ABI is experimental and intended for RFC review.
+
+What:		/sys/kernel/security/kap/kap.default
+Date:		October 2026
+KernelVersion:	RFC
+Contact:	Ketan Bhardwaj <ketan@armoriq.io>
+Description:
+		Read or write "open" or "closed". When closed, a task
+		outside the initial PID namespace that is bound to no igroup
+		cannot start a program.
+
+What:		/sys/kernel/security/kap/igroups/
+Date:		October 2026
+KernelVersion:	RFC
+Contact:	Ketan Bhardwaj <ketan@armoriq.io>
+Description:
+		Directory of Intent Lineage Groups. Create an igroup with
+		mkdir, as a cgroup is created.
+
+What:		/sys/kernel/security/kap/igroups/<igroup>/kap.install
+Date:		October 2026
+KernelVersion:	RFC
+Contact:	Ketan Bhardwaj <ketan@armoriq.io>
+Description:
+		Write the lineage root, authority epoch, optional expiry and
+		transition, and the authority as one key=value document in a
+		single write. The fields commit together or not at all.
+
+What:		/sys/kernel/security/kap/igroups/<igroup>/kap.procs
+Date:		October 2026
+KernelVersion:	RFC
+Contact:	Ketan Bhardwaj <ketan@armoriq.io>
+Description:
+		Write a pid to bind that process, with all of its threads,
+		to the igroup. Reads return the pids written.
+
+What:		/sys/kernel/security/kap/igroups/<igroup>/kap.lineage_root
+Date:		October 2026
+KernelVersion:	RFC
+Contact:	Ketan Bhardwaj <ketan@armoriq.io>
+Description:
+		Read or write the opaque lineage root for the igroup.
+
+What:		/sys/kernel/security/kap/igroups/<igroup>/kap.authority_epoch
+Date:		October 2026
+KernelVersion:	RFC
+Contact:	Ketan Bhardwaj <ketan@armoriq.io>
+Description:
+		Read or write the current authority epoch. A lower value is
+		refused, and a write clears revoked mode. Bound tasks whose
+		recorded epoch is stale fail KAP checks closed.
+
+What:		/sys/kernel/security/kap/igroups/<igroup>/kap.authority
+Date:		October 2026
+KernelVersion:	RFC
+Contact:	Ketan Bhardwaj <ketan@armoriq.io>
+Description:
+		Read or write the authority document for the igroup, in a
+		strict subset of JSON, with a "predicates" array, each predicate having a
+		"kind" and "allow" and "deny" arrays of patterns. The
+		Kernel Assurance Plane design document lists the kinds and
+		how patterns match.
+
+What:		/sys/kernel/security/kap/igroups/<igroup>/kap.expires_at
+Date:		October 2026
+KernelVersion:	RFC
+Contact:	Ketan Bhardwaj <ketan@armoriq.io>
+Description:
+		Read or write the authority expiry in seconds since the Unix
+		epoch, or 0 for none. An expiry already in the past is
+		refused. Once it passes, every check for the igroup fails
+		closed.
+
+What:		/sys/kernel/security/kap/igroups/<igroup>/kap.transition
+Date:		October 2026
+KernelVersion:	RFC
+Contact:	Ketan Bhardwaj <ketan@armoriq.io>
+Description:
+		Write a transition record whose sequence number is higher
+		than the last one, to prevent replay. Reads return the last
+		sequence number.
+
+What:		/sys/kernel/security/kap/igroups/<igroup>/kap.mode
+Date:		October 2026
+KernelVersion:	RFC
+Contact:	Ketan Bhardwaj <ketan@armoriq.io>
+Description:
+		Read or write igroup mode. Supported values are "enforce" and
+		"revoked". A revoked igroup refuses every operation.
+
+What:		/sys/kernel/security/kap/igroups/<igroup>/kap.events
+Date:		October 2026
+KernelVersion:	RFC
+Contact:	Ketan Bhardwaj <ketan@armoriq.io>
+Description:
+		Read recent KAP decisions as JSON lines with the fields
+		ts_ns, igroup, decision, operation, target, reason, epoch,
+		root and pid.
+
+What:		/sys/kernel/security/kap/igroups/<igroup>/kap.igfd
+Date:		October 2026
+KernelVersion:	RFC
+Contact:	Ketan Bhardwaj <ketan@armoriq.io>
+Description:
+		Read the igroup's name, epoch and lineage root on one line.
diff --git a/Documentation/security/index.rst b/Documentation/security/index.rst
index 00650dcf3..937193b13 100644
--- a/Documentation/security/index.rst
+++ b/Documentation/security/index.rst
@@ -18,6 +18,7 @@ Security Documentation
    siphash
    tpm/index
    digsig
+   kap
    landlock
    secrets/index
    ipe
diff --git a/Documentation/security/kap.rst b/Documentation/security/kap.rst
new file mode 100644
index 000000000..3dbc92b80
--- /dev/null
+++ b/Documentation/security/kap.rst
@@ -0,0 +1,341 @@
+.. SPDX-License-Identifier: GPL-2.0
+
+======================
+Kernel Assurance Plane
+======================
+
+Kernel Assurance Plane (KAP) introduces an objective-scoped authority context as
+a kernel object. Intent Lineage Groups (igroups) are that object: an externally
+managed authority whose lifetime is tied to an objective rather than to a
+process, a thread group or a sandbox, that a trusted controller can update or
+revoke while unmodified worker tasks keep running.
+
+This document describes the design for review. It lists the alternatives that
+were considered for each decision and the questions on which maintainer feedback
+is wanted. The central question is in `Authority lifecycle versus enforcement
+mechanism`_: whether the novel part below should be a small authority-lifecycle
+facility that composes with Landlock and existing LSM hooks for the actual
+mediation, rather than a self-contained LSM that carries its own.
+
+What this is and is not
+=======================
+
+The distinctive part of KAP is not path or syscall mediation. Landlock already
+restricts a task's access to the filesystem and to a few other operations, often
+more completely than the checks here, and seccomp already filters syscalls. KAP
+does not try to replace or improve on either.
+
+What Linux does not provide today is an authority context with these four
+properties together:
+
+* It is **externally managed**. A trusted controller, not the task itself,
+  installs and changes it. This is unlike Landlock and seccomp, where a task
+  restricts itself and cannot be restricted further from outside once running.
+* Its **lifetime is tied to an objective**, not to a process, a thread group or
+  a sandbox. Several objectives can run in one environment, each held to its own
+  authority.
+* It can be **updated or revoked in place** by the controller, and the change
+  takes effect at the next operation of an already running task, without that
+  task cooperating and without killing it.
+* It is **inherited** across fork, exec and setns, so the authority follows the
+  work rather than a particular executable or label.
+
+Everything else in this RFC, the set of checked operations and how each is
+matched, exists to make that authority context enforceable. Those checks overlap
+with Landlock and with existing hooks, and the open question below is whether to
+keep them in KAP or delegate them.
+
+A motivating example
+====================
+
+Two objectives, O1 and O2, run as separate worker tasks in one environment. Both
+start with authority to read ``/workspace`` and ``/package-cache`` and to reach
+the package registry. They are bound to two igroups.
+
+O1 finishes its first stage. The controller installs a narrower authority
+generation for O1: no package cache, no network. It installs it at O1's current
+epoch, so the worker that is already bound stays current. O2's igroup is
+untouched.
+
+From its next check, the already running O1 worker is held to the narrower
+authority. It cannot reach the cache or the network even though it could a
+moment ago, it was not asked to drop anything, it was not restarted, and O2 is
+unaffected. To revoke O1 instead, the controller raises O1's epoch; the bound
+worker's epoch no longer matches the igroup's and its next check fails closed.
+
+This is the behaviour that a self-restriction model cannot express. Landlock and
+seccomp restrict the calling thread and its future children at the point the
+thread asks; they offer no way for an outside controller to narrow or revoke the
+authority of a task that is already running, per objective, while a second
+objective beside it is left alone. That per-objective, externally revocable
+lifecycle is what KAP adds.
+
+Model
+=====
+
+``igroup``
+  Intent Lineage Group, the unit KAP enforces. An igroup owns an authority
+  snapshot, a lineage root, the current epoch, an optional expiry, a transition
+  sequence, its bound tasks and an event log. A process is bound by writing its
+  pid to the igroup, which binds all of its threads. Children inherit the
+  binding, and it is kept across exec and setns.
+
+``authority snapshot``
+  The predicate set for one igroup epoch. A deny wins over an allow, and an
+  operation that no predicate allows is refused. The snapshot is compiled once
+  when it is installed.
+
+  The snapshot is the model's authority representation; its on-the-wire form is
+  not. In this RFC that form is a document in a strict subset of JSON, used only
+  because it is easy to produce from the prototype runtime::
+
+    {"predicates":[{"kind":"file","allow":["/srv/work"],"deny":["/srv/work/keys"]},
+                   {"kind":"exec","allow":["/usr/bin/*"],"deny":[]}]}
+
+  The JSON subset is a prototype representation, not part of the model. Any
+  userspace policy format is translated to the snapshot in userspace, before
+  install. The kernel-facing questions are the representation's bounds, its
+  validation, and atomic install and update, not accommodating a configuration
+  language. A bounded, versioned binary form, or reuse of an existing ruleset
+  format such as Landlock's, is the intended direction and is question 4 under
+  `Questions for maintainers`_.
+
+  The predicate kinds, and the limits of each as currently implemented:
+
+  * ``exec``, ``file``: a path, matched against the path and everything below
+    it. File predicates also govern rename, link, unlink, mkdir, rmdir, mknod,
+    symlink and truncate, checked as the parent directory plus the name, so a
+    file cannot be moved into a denied path. A program is allowed by the path it
+    resolves to and refused by a deny on that path or on the name it was started
+    with. This is ordinary path mediation and overlaps Landlock.
+  * ``net``: connect() only, matched as ``address:port`` such as
+    ``192.0.2.1:443``, or ``family:N`` for a family other than IPv4 and IPv6. A
+    connect with ``AF_UNSPEC`` is not checked; ``AF_UNIX`` is checked as
+    ``ipc``. bind(), listen() and already connected or accepted sockets are not
+    covered. This is not a service-side network policy.
+  * ``ipc``: Unix domain checks are coarse: ``unix:stream_connect`` and
+    ``unix:may_send`` do not yet identify the endpoint. For a pathname socket
+    the resolved endpoint is the right target and is not yet used; an abstract
+    socket needs its own semantics. ``sysv:flag=N`` is only the flag passed to
+    ipc_permission() and does not identify the object, so this is not SysV IPC
+    confinement.
+  * ``descriptor``: a file_receive check on the resolved path of a file received
+    over a Unix socket. It is not a descriptor lifecycle model; using a
+    descriptor already held, and accessing a mapping already established, are
+    separate and are not covered by this kind.
+  * ``procfs``: path-based matching under ``/proc`` with the caller's own pid
+    normalised to ``/proc/self``. It is not a general procfs security model.
+  * ``execmem``: the path of the mapped file, or ``anonymous``.
+  * ``cred``: ``uid=U`` and the other id fields, ``groups`` or ``capset``.
+  * ``namespace``: ``TYPE:OPERATION`` for clone, unshare and setns. See
+    question 5 under `Questions for maintainers`_ on using existing hooks for
+    these instead.
+  * ``ptrace``: ``same-igroup``, ``igroup=NAME`` or ``unconfined``.
+  * ``bpf``: ``cmd=N``, with ``map_type=N`` or ``prog_type=N``.
+  * ``io_uring``: ``override_creds``, ``sqpoll`` and ``uring_cmd`` only. These
+    three checks are not a blanket disable of io_uring and do not carry the
+    submitting task's authority onto every asynchronous operation.
+
+``epoch``
+  Monotonic authority generation, stamped on a task when it is bound. Installing
+  a new authority at the same epoch re-points a bound task at it without
+  interrupting the task. Raising the epoch past what a bound task carries makes
+  its every check fail closed until it is bound again, which is how an authority
+  is revoked.
+
+``lineage root``
+  An opaque reference supplied by userspace that ties the installed authority to
+  a committed execution lineage. The kernel stores it and reports it in events;
+  it does not interpret or verify it in this version. Whether a refined snapshot
+  is a valid narrowing of its predecessor is a trusted-userspace responsibility,
+  not a kernel check.
+
+Deployment and privilege model
+==============================
+
+KAP is meant for a supervised agent runtime, not for an unprivileged application
+that installs its own sandbox. The task running under an igroup is not the
+authority for what that igroup may do; the fact that a user started the work is
+not itself a grant.
+
+A trusted, privileged runtime combines the task, its workspace, the tool
+contracts, credential bindings, administrator policy and any approvals into the
+compiled snapshot, installs it, binds the worker, and then runs the worker
+unprivileged. Writes to the control plane are authorised against the initial
+user namespace. The worker cannot widen its own authority; it can only have it
+narrowed or revoked from outside.
+
+Control plane
+=============
+
+KAP state lives under ``/sys/kernel/security/kap``::
+
+  /sys/kernel/security/kap/
+    kap.default
+    igroups/            created with mkdir, as cgroups are
+      <igroup>/
+        kap.install
+        kap.procs
+        kap.lineage_root
+        kap.authority_epoch
+        kap.authority
+        kap.expires_at
+        kap.transition
+        kap.mode
+        kap.events
+        kap.igfd
+
+``kap.default``
+  ``open`` (the default) or ``closed``. When closed, a task outside the initial
+  PID namespace that is bound to no igroup cannot start a program, so a bind
+  that failed cannot leave a workload running without authority.
+
+``kap.install``
+  Write the lineage root, epoch, optional expiry and transition, and the
+  authority as one ``key=value`` document in a single write. They commit
+  together or not at all.
+
+``kap.procs``
+  Write a pid to bind that process, with all of its threads, to the igroup.
+  Reads return the pids written.
+
+``kap.lineage_root``, ``kap.authority``
+  Read or write the lineage root or the authority document. A write to
+  ``kap.authority`` is compiled before it replaces the current authority; a
+  document that does not compile leaves it unchanged.
+
+``kap.authority_epoch``, ``kap.expires_at``
+  Read or write the epoch, or the expiry in seconds since the Unix epoch (0 for
+  none). A lower epoch, or an expiry already in the past, is refused. Raising
+  the epoch past what a bound task carries fails that task closed from its next
+  check. Writing an epoch, or installing authority, also clears revoked mode.
+
+``kap.transition``
+  Write a transition record whose sequence number is higher than the last one.
+  Reads return the last sequence number.
+
+``kap.mode``
+  ``enforce`` or ``revoked``. A revoked igroup refuses every operation.
+
+``kap.events``
+  Read recent decisions as JSON lines with the fields ``ts_ns``, ``igroup``,
+  ``decision``, ``operation``, ``target``, ``reason``, ``epoch``, ``root``
+  (the lineage root) and ``pid``.
+
+``kap.igfd``
+  Read the igroup's name, epoch and lineage root on one line. The name is
+  reserved for future igroup file descriptors.
+
+Design decisions
+================
+
+Authority lifecycle versus enforcement mechanism
+------------------------------------------------
+
+This is the decision we most want feedback on, because it shapes the rest.
+
+The current series is a self-contained LSM: it holds the igroup authority
+lifecycle and also performs the operation mediation at existing LSM hooks. Most
+of that mediation, path access in particular, overlaps with Landlock and could
+be expressed with it.
+
+The alternative is to keep only the novel part in KAP, the externally managed,
+per-objective, revocable authority lifecycle with binding and inheritance, and
+to compose it with Landlock and existing hooks for the actual enforcement, so
+that an igroup's current generation drives a Landlock ruleset and other existing
+checks rather than a KAP-private predicate engine. That is a smaller and more
+upstreamable facility, but a larger change from this code.
+
+We implemented the self-contained form first because it is what runs today and
+makes the model concrete. We would rather present the authority-lifecycle
+facility that composes with existing enforcement if the subsystem agrees that is
+the right shape. Question 1 under `Questions for maintainers`_ asks exactly this.
+
+Where the control plane lives
+-----------------------------
+
+Igroups are created and destroyed by userspace, so the control plane needs
+directories that userspace can create. securityfs does not allow userspace
+mkdir.
+
+Considered:
+
+* A dedicated filesystem mounted at ``/sys/fs/kap``, the prototype's first
+  interface. It works, but puts security state outside securityfs, where the
+  other LSMs keep theirs.
+* securityfs with control files, for example writing a name to a ``create`` file
+  to make an igroup. This keeps everything in securityfs but replaces mkdir and
+  rmdir with a private protocol that every tool has to learn.
+
+Chosen: a small internal filesystem that the kernel mounts itself and links
+under securityfs, the approach AppArmor uses for policy namespaces
+(``apparmorfs``, linked as ``/sys/kernel/security/apparmor/policy``). Users only
+see paths under securityfs, and an igroup is created with mkdir, the way a
+cgroup is.
+
+Igroups rather than a cgroup controller
+---------------------------------------
+
+Considered: making KAP a cgroup controller, since igroups are created like
+cgroups and follow the process tree.
+
+Chosen: a separate hierarchy. Linux can of course group tasks, including across
+setns; the point is not that it cannot. It is that we want the authority
+lifecycle to be independent of the resource hierarchy. A container usually
+places all of its tasks in one cgroup, while several objectives can run inside
+it, each needing its own authority and its own independent update and
+revocation. Tying authority to resource partitioning would prevent that.
+
+An authority-lifecycle object rather than BPF LSM programs
+----------------------------------------------------------
+
+Considered: carrying the model as BPF LSM programs.
+
+A BPF LSM can enforce at security hooks, and a BPF implementation could carry
+parts of this, the per-operation checks in particular. So the question is not
+which mechanism enforces, but which authority-lifecycle semantics should be a
+shared, in-tree contract: how an authority object is created, attached to a
+task, inherited across fork, exec and setns, updated to a new generation, and
+revoked, with those transitions taking effect for already running tasks. Those
+semantics are kernel object state that we think belongs in one auditable place
+rather than being re-implemented per deployment. Which mechanism then performs
+the mediation is the subject of the lifecycle-versus-enforcement decision above.
+
+The kernel enforces the snapshot, not a policy language
+-------------------------------------------------------
+
+Considered: parsing a policy language in the kernel.
+
+Chosen: the kernel accepts only a compiled predicate snapshot. From the
+kernel's point of view that installed snapshot is the policy. Objective
+interpretation, authorization decisions and validation of the upstream
+artifacts stay in privileged userspace; the kernel enforces the installed
+snapshot and the execution binding, and compiles the snapshot into per-kind
+pattern sets once at install time.
+
+Questions for maintainers
+=========================
+
+1. Should this be a minimal authority-lifecycle facility (bind and inheritance,
+   atomic generation update, revocation, with lifecycle kept separate from any
+   sandbox implementation) that composes with Landlock and existing hooks for
+   enforcement, rather than a self-contained LSM with its own mediation? See
+   `Authority lifecycle versus enforcement mechanism`_.
+2. Is an internal filesystem linked under securityfs, as AppArmor does,
+   acceptable for a control plane that needs userspace mkdir?
+3. Should igroup removal follow cgroups, with rmdir allowed once no task is
+   bound?
+4. The predicate snapshot's wire form is a JSON subset and experimental. Is a
+   bounded, versioned binary format preferred, or reuse of an existing ruleset
+   format such as Landlock's?
+5. For namespace transitions through unshare, clone and setns, this series calls
+   KAP directly. If the target tree has, or would accept, LSM hooks for those
+   transitions, we would use them instead of calling KAP directly. Which
+   existing or proposed hooks should we build on?
+6. The LSM ID is provisional and should be confirmed.
+
+RFC status
+==========
+
+This interface is experimental. The RFC is intended to make the authority and
+lineage model reviewable, not to freeze the userspace ABI.
-- 
2.43.0


