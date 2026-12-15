Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 72D77606A32D
	for <linux-mm@archiver.kernel.org>; Tue, 15 Dec 2026 13:51:54 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=YRLJDslQ
Received: by kanga.kvack.org (Postfix)
	id 6CFD36B00EF; Tue, 15 Dec 2026 08:51:52 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 681826B05B1; Tue, 15 Dec 2026 08:51:52 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 5704F6B05B5; Tue, 15 Dec 2026 08:51:52 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0011.hostedemail.com [216.40.44.11])
	by kanga.kvack.org (Postfix) with ESMTP id 32FFC6B00EF
	for <linux-mm@kvack.org>; Tue, 15 Dec 2026 08:51:52 -0500 (EST)
Received: from smtpin21.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay04.hostedemail.com (Postfix) with ESMTP id B9A571A04D8
	for <linux-mm@kvack.org>; Tue, 15 Dec 2026 13:51:51 +0000 (UTC)
X-FDA: 85546355622.21.24BF428
Received: from us-smtp-delivery-124.mimecast.com (us-smtp-delivery-124.mimecast.com [170.10.133.124])
	by imf19.hostedemail.com (Postfix) with ESMTP id 544751A000C
	for <linux-mm@kvack.org>; Tue, 15 Dec 2026 13:51:49 +0000 (UTC)
Authentication-Results: imf19.hostedemail.com;
	dkim=pass header.d=redhat.com header.s=mimecast20190719 header.b=YRLJDslQ;
	dmarc=pass (policy=quarantine) header.from=redhat.com;
	spf=pass (imf19.hostedemail.com: domain of amarkuze@redhat.com designates 170.10.133.124 as permitted sender) smtp.mailfrom=amarkuze@redhat.com
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1797342709;
	b=gkQZbhw1ztSLcsgKX9cDIiKaaHtDpDXnN0KRgkxW7h/OvpVlXEPy1RlZ/CoUvHkJaEO3ly
	nzJcl/V4a8u1s+cJxUt9B0Wr6QFw1/B9d6UJ0bXTUAJ2SU4MVGgoeapxAFVtHqjgzSGK5A
	BZuNb+X/qbXERRkQQR5OkQmDaZUeYos=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1797342709;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=TeKB/9NR11xIAGtxnEFbR82FRZ6Gwf/uxYC3HPuNkbA=;
	b=2aPEuyN9K5C8e5Th3REdQyKoruCfT3uE5ymwxepJU2vd6JgP/34zp/Y9gLQIz1DUGi/WfH
	aD11woNrxaaz0K1nM1htz1DudV8ygW82d/0MtB/YKg6XvxqkWdjBmYvntGRFPcqVbOgVYR
	mNtW8ZfT+8Hiuzk3DjNK3Lx66Po2rK0=
ARC-Authentication-Results: i=1;
	imf19.hostedemail.com;
	dkim=pass header.d=redhat.com header.s=mimecast20190719 header.b=YRLJDslQ;
	dmarc=pass (policy=quarantine) header.from=redhat.com;
	spf=pass (imf19.hostedemail.com: domain of amarkuze@redhat.com designates 170.10.133.124 as permitted sender) smtp.mailfrom=amarkuze@redhat.com
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
	s=mimecast20190719; t=1797342708;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=TeKB/9NR11xIAGtxnEFbR82FRZ6Gwf/uxYC3HPuNkbA=;
	b=YRLJDslQyLN6HFaCT+27jEGb3LKuU26nzwpVVBx9YDZWEDnc+7vs4SyBgmwyvFVQmqGHwH
	RDRlgLCkHQwScufD5NXtor1ohghXcd32NV82phq4OmZ5PNxMEDl3W4omfuF5yxM4fwdX5H
	ewQy+BTucP5uRnxihajuujPS8DRQV+c=
Received: from mail-ej1-f69.google.com (mail-ej1-f69.google.com
 [209.85.218.69]) by relay.mimecast.com with ESMTP with STARTTLS
 (version=TLSv1.3, cipher=TLS_AES_256_GCM_SHA384) id
 us-mta-142-yJqZZUGAMuWMSoSVZ5wW3A-1; Tue, 15 Dec 2026 13:51:47 +0000
X-MC-Unique: yJqZZUGAMuWMSoSVZ5wW3A-1
X-Mimecast-MFC-AGG-ID: yJqZZUGAMuWMSoSVZ5wW3A_1797342706
Received: by mail-ej1-f69.google.com with SMTP id a640c23a62f3a-c565de31d0aso45455866b.0
        for <linux-mm@kvack.org>; Tue, 15 Dec 2026 05:51:47 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797342706; x=1797947506;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=TeKB/9NR11xIAGtxnEFbR82FRZ6Gwf/uxYC3HPuNkbA=;
        b=XJb1kslSkmdw0QSXXYe2uxeuRIxZUzZuucbbJKBxQZ9bpf5yhLMn87Fxz801cKx/kx
         jTiSkbB1zzKkGwV5hMmaDegOtD31ycCjdJMVKsg/pwXdlZu8oO5W93P0s2XE/rUXpOD2
         aX8v/AE7tezpcJYFCvRYIuZsZsowMYZYrrGbsdXCRDzzhkN0p9vXjiRt7vImcDzbcHMV
         W86b96G6A404OXrei2BR6HwwuEn1EgnXRpxmrVhTBmHJTmA6/BOAg4W0tpBqTrwU7bwe
         xu438puT+tPl3gQgQRxN4I4GDdyR1MG4bPUEiflyJUBz++oGfY0TiSTMtDxHm5JGS8Vv
         3/qA==
X-Forwarded-Encrypted: i=1; AL+hErHk7Qx4hkie3GPBCX7Lf/jJE43H2PA+druM9hlvmuy4yKVcrC0BU5YGppqK2C7D87TRJcpUgD/hCA==@kvack.org
X-Gm-Message-State: APuU4Z+Gkv1prubG/HiMnyL1AAmsQP2III/RoUi2UpugoHqoHhC9MFan
	Kapdu0uhARK76kLuWDlSxqQIM3WpafhW2ohEWDL4N7qJaQKAsRSCSecxUVQ1hiHXtb4gIGPIrIU
	87rJFmlI189tbvoMI2koKMktu+6lHAn2VeU9uRZeHkMdyC3hkDsbx
X-Gm-Gg: AZFdTZcwLk7sRK2p60vDwhbO7VVFwUKVjRe9d3DOA/owwNg1/l0wbhRVVWCLz2/oql2
	pdFcus82UiSLbsLNX7jjtQjSRT2X6A/5sj7MvkUxjiOZg5ENw5YIw+gPTZjuY/ppa0RmX3MwPND
	NPTklszk09m2Zcv6/qs+GLNwvkRW04mfGcplGisAaI7fhFK7uihJOnwXMFHU0a6Cf6HIyHTH6OJ
	a2kUsBy5oyVpHOMUBWdVerP/W2WpB1pTHB/z8kmK4DSDDtVS11ySZDoNv+dfyOqt6bicCWaTnjW
	FR0GIC5OIMODRzoJ/GgjoHX0Myda5tUw6NSyi8LKOOjz1g7mPRLftkz+ZuecYq+zKnoENnKw7ow
	knOcmRQW7DVEmrW7xZmIVYxegtzGqZZInE4pC3NVf4HVh74M7Fwt1bAZHF30tMwZYMRFIBWFCbq
	f98LAer2wXkOPeJaV3KFTgjWP9hH3AKq0M0+uT1/dpG7kEGM3riQ1EGm6FzKv3/9l3vMSbM2f+n
	zPtymrVBcj9cezHqU5BbwjSUCg2M7qDTppe0/e1UQZHfGWxI7OH
X-Received: by 2002:a17:907:1610:b0:c54:a70a:a718 with SMTP id a640c23a62f3a-c55f39aae8bmr689667666b.46.1797342705987;
        Tue, 15 Dec 2026 05:51:45 -0800 (PST)
X-Received: by 2002:a17:907:1610:b0:c54:a70a:a718 with SMTP id a640c23a62f3a-c55f39aae8bmr689663766b.46.1797342705484;
        Tue, 15 Dec 2026 05:51:45 -0800 (PST)
Received: from cluster.. (4f.55.790d.ip4.static.sl-reverse.com. [13.121.85.79])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c56577f89aasm64411766b.18.2026.12.15.05.51.44
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 15 Dec 2026 05:51:45 -0800 (PST)
From: Alex Markuze <amarkuze@redhat.com>
To: Aditya Merchant <adityamerchant08@gmail.com>
Cc: Ilya Dryomov <idryomov@gmail.com>,
	Xiubo Li <xiubo.li@clyso.com>,
	"Matthew Wilcox (Oracle)" <willy@infradead.org>,
	Jan Kara <jack@suse.cz>,
	Viacheslav Dubeyko <slava@dubeyko.com>,
	Andrew Morton <akpm@linux-foundation.org>,
	Suren Baghdasaryan <surenb@google.com>,
	Tal Zussman <tz2294@columbia.edu>,
	David Howells <dhowells@redhat.com>,
	ceph-devel@vger.kernel.org,
	linux-fsdevel@vger.kernel.org,
	linux-mm@kvack.org,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH 0/2] libceph, mm: remove the last users of __page_cache_alloc()
Date: Tue, 15 Dec 2026 13:51:43 +0000
Message-Id: <20261215135143.3661608-1-amarkuze@redhat.com>
X-Mailer: git-send-email 2.34.1
In-Reply-To: <20261214041917.2370-1-adityamerchant08@gmail.com>
References: <20261214041917.2370-1-adityamerchant08@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-Mimecast-Spam-Score: 0
X-Mimecast-MFC-PROC-ID: 96vGaA6gN5QV8QTMR-THy5objnIFvuyLd1gJIGMZuKU_1797342706
X-Mimecast-Originator: redhat.com
Content-Transfer-Encoding: 8bit
content-type: text/plain; charset="US-ASCII"; x-default=true
X-Rspamd-Server: rspam11
X-Rspam-User:
X-Stat-Signature: k9zqfqu8z88199pqfn5ppct9e546zypq
X-Spam-Status: No, score=-15.6 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,
	USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Rspamd-Queue-Id: 544751A000C
X-HE-Tag: 1797342709-876312
X-HE-Meta: U2FsdGVkX1+h/b341VxKFJzlFW6f3u8Mg0h7UgGqjbD7+xTJacB1t9ievGVl+nQ3Tc9u+SLciTru1scW7EDnJlvJjVTd9chZGRrqolVawxq9/gWnCx+CwWzWMAA75fcMS8juw892GJdSAgrII89fW4nMJpBATJ3zZiT8QF4xaZnMs2Ib3kXYiAo3UICoGun7kgo7zRnnVHiQ8Un2RFPdf3b+C0bWpExlxc8Rem5cqN3w1nvGY+iRarVRF7MjWXc8TZ9WRzTGdbI2cRErq5qWYOqaQIzURskR7LXC2LcYh+QLKLlcyoiSCu0W8LU2UjMqgiaJBkxJlKwbn4mc3ZQYsumFvgBL0AN7FNchhgBm+ve3XCjszsLzBGHj/r8lhbEv5zddqQRZIUd+X23xpGFmWt3c+KuVl5tlsW2U36AyuOPr9iZSXcW/CFlBOjR0Mf0Xgco1sTXCYaTNE5W/lIzcUCgstceOl0DtdEbSKNF97vR1eqiWbo3pvD0kC8si66agdNehxUbNnY+7+qNn+8XuM/38S/NGAPe6guFBX6UPyBgdw2vGNrDc97Elm0MsWg3oMWh2GTGgFNwCU4BIknKi/d099G3jTjp3XxXMsOrF0tNys2Gje5IAza83TZCOREgvqa4wZgvdDOz0/Ni7POlFkbdMpE6HGjhhNKrg/ceCTQ6PF4VdfMR0d77BRidid4VNl7VPV92wv76oYQ//pI6OhLAY4uSoqLSG1za6qUoF441iMoO7jp6fXApgDCifhKB3LHq/B+o/fQwmbvK+/inviOyaJ+DjU5abhXw+7CxAA33o4z3xIrCJ+dB7XobvM193e3owi9wffsmATU3Ae/D1UEZiEA4vtLOeu7VFrXf9qDMOJEbPSHYua0jNy76hRB+SE8fEoWQoaDAls4qu+Ke5ZQpOgaiITQWYt0tVWU+nBmNSIli0FYwPuC/Gd2WQmFQMopxfUTSdVNl7dwbSmMM
 VOK4Qsb2
 /bzf9Rg7d8B7Tx6iwbWN/zxjTg0a0U8K4SCSom4OXOkxo53M09q98u18Foi0SFtkINSOpKTNi8y2E/A3GYuio+LePpUr6ECw5+dQlsgRYDw6IfxWlBR6wADAq8TpRS8SJnAmUhr2xp4wLEfM4fB5dBowqxTE61w3ZLQpALbQy1zxFULA9hwV/qgQNML2t+uihy6coR/ICP+5CAkET9Piz0LHr4ak+nrVzei+GcFva7WT8tP3s1jMI3I25D9X0yO/B6fsYQWgFJmfRgojEVWk+s/46meQLzzvJnoNv/Fcn85Tlwtl8AtkHRo9MyL9RR8qrM1Cu557cGwvuh0mkTOuSeRW6mgqcNei0lgkLLT0hK7sjEXj6U7Oh7MzlqXgp9qagYWlr0mdfl/w0OV61uQ3ekyv54w6fLRzzng4o8jissDj7YNjBMuTyiq99j2h1xHrmCEvCekhQ2L6UpXsNtwJRxKC0pjMNC1/YcRj+V+DB2bfndyBEyeJJTUMfvCboQzyi2vuOmCOKepFo3YvdeMCB9sFQv1QIL5FLGgXOgnuL5q8qCZvhvNJfMlIQKkf3JqYvSfuS3pjU0vz5GroTs+wKeYPyU43Ot0fqjVLJBLZXHgYU262KG+hYMO/vxg==
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi Aditya,

The pagelist pages are private message buffers, so they don't need
page-cache spreading. Converting both allocation sites leaves no
other callers of __page_cache_alloc().

For both patches:

Reviewed-by: Alex Markuze <amarkuze@redhat.com>

Thanks,
Alex

