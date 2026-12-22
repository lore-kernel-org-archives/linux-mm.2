Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 8B88C606A337
	for <linux-mm@archiver.kernel.org>; Tue, 22 Dec 2026 16:25:02 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=readmodwrite-com.20260707.gappssmtp.com header.i=@readmodwrite-com.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=DSYoLj3X
Received: by kanga.kvack.org (Postfix)
	id 821C56B05B5; Tue, 22 Dec 2026 11:24:59 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 762846B05B7; Tue, 22 Dec 2026 11:24:59 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 626FA6B05B9; Tue, 22 Dec 2026 11:24:59 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0017.hostedemail.com [216.40.44.17])
	by kanga.kvack.org (Postfix) with ESMTP id 301D66B05B5
	for <linux-mm@kvack.org>; Tue, 22 Dec 2026 11:24:59 -0500 (EST)
Received: from smtpin09.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay07.hostedemail.com (Postfix) with ESMTP id A151016032B
	for <linux-mm@kvack.org>; Tue, 22 Dec 2026 16:24:58 +0000 (UTC)
X-FDA: 85572143076.09.A5EA00C
Received: from mail-wr1-f52.google.com (mail-wr1-f52.google.com [209.85.221.52])
	by imf04.hostedemail.com (Postfix) with ESMTP id BAB2A40012
	for <linux-mm@kvack.org>; Tue, 22 Dec 2026 16:24:56 +0000 (UTC)
Authentication-Results: imf04.hostedemail.com;
	dkim=pass header.d=readmodwrite-com.20260707.gappssmtp.com header.s=20260707 header.b=DSYoLj3X;
	dmarc=none;
	spf=none (imf04.hostedemail.com: domain of matt@readmodwrite.com has no SPF policy when checking 209.85.221.52) smtp.mailfrom=matt@readmodwrite.com
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1797956696;
	b=qrAb/Bra6qeEomZaCLSaeUWedSmzq0OHFV/kbuKGCIFvebf9KPjB2UyDt53LRdu9SylqfE
	JC2ZC7j6WqmLFdA7w0v93UtbuNla5W3k09sbpV/AyzJSg70prRKuJGFJ708Wzo44lEx4jP
	DYcKQ5gjvFQxkl50OBac6jTw0MO96Og=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1797956696;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=X5e7159eA2D5O0NaS8XjZkX3bm4G+z/BpJbLjZ0eJlI=;
	b=pH8M2BpsNI2etVF6tj5ACdiT2RP404yvkC7SYRT5p3SID1fEzO7gk1UAjDmhTNQg3VrwCs
	w3xEL2jFmTLAuk+HmVpu9QlK0RPdbbhHimKyOzHEPBplJvGI5cSN7/UO5z6oi0gxkl7glt
	zFVqLUoW377QXKqKQJ86cTvii4zzUZU=
ARC-Authentication-Results: i=1;
	imf04.hostedemail.com;
	dkim=pass header.d=readmodwrite-com.20260707.gappssmtp.com header.s=20260707 header.b=DSYoLj3X;
	dmarc=none;
	spf=none (imf04.hostedemail.com: domain of matt@readmodwrite.com has no SPF policy when checking 209.85.221.52) smtp.mailfrom=matt@readmodwrite.com
Received: by mail-wr1-f52.google.com with SMTP id ffacd0b85a97d-4ecce8cff9aso670384f8f.1
        for <linux-mm@kvack.org>; Tue, 22 Dec 2026 08:24:56 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=readmodwrite-com.20260707.gappssmtp.com; s=20260707; t=1797956695; x=1798561495; darn=kvack.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=X5e7159eA2D5O0NaS8XjZkX3bm4G+z/BpJbLjZ0eJlI=;
        b=DSYoLj3XNTVmGSzXJdEd8j+FwXSNuOmmrQ8YlMDX7QVckzwzXEYr0Y11h44JXdS2My
         jRMUzOXv9v3o637V8jszk+Glrg8RwhHM71kXKlAJ46lDORQmtHU+EF60fz803EO2ZJHc
         GU8+uHxS2aWajels5e3aStuw7nX5RZAf8DRHpOUToz/Knl1NSHtiVxe2n5NLobHoJxQ8
         9s4Ejt+P+LxrJ/GZbhATAhh0WVgCkqDrzvB+TVbTcCE3IqwAb1XLZ7tWyAVRHVQiel2d
         OeTkOpXdmHWQKHnKh36KaTqSDnmEo/23+KJWQ5HBghHZrT8apTr8eyLUSQtR3mVuDBlE
         lwmQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797956695; x=1798561495;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=X5e7159eA2D5O0NaS8XjZkX3bm4G+z/BpJbLjZ0eJlI=;
        b=tc1qPgQftjVone07w4hQJucUIcugJ7dhHksWPE1J2Ga42lked2Ogew9DMgfenC7Dj3
         mQpTUT0/8O+QEEGxx7aXArJsH5s0K4Pf1Ix/LE7o9Xl0LT6DXavHZHWKsd0urlAC2UwS
         48vWNngEhQNQgtqaDOxE2WUmt0hbhQOxstjiPGH1YcVibTpaSpf4TBByNGf0vKFZRgLS
         NJt0h4Pkd2/lFhTEh29JCvZPXD6sJE8ZveSOmCLjHy/MRQ5KNfZISIvfbY02k04P87c2
         K3I1PnyOMiEjB+RlVj1fk2oPeiAtjFtjxW/bncyLdzds3HKytmDdzRWy/hFyQQRqTuU1
         tmKA==
X-Forwarded-Encrypted: i=1; AL+hErENQmZ8qLuS/AURxu1OoqESsScWtvYUQ3BXRtIJG50lpSphnVKP8g9jxoQ/lmOlQnKeSd7u4LmHZg==@kvack.org
X-Gm-Message-State: AB4q+uFuLgnO5S8IXgbGo1ZDeQWx2CTDBR4/tTkT/9Dz4fwzHHK49xC8
	OfXeFFjEBheFLSWFn9IpyWI+Cem8t3qnDDKoNSEl/2q4+UFOW4z35zoiyZEvy/7Qt0M=
X-Gm-Gg: AZFdTZen/CcqbCCuQrW3XtgvseXjhIc6riCYf/+88nxJO6/tXuToVEa7eg29kK0N7r/
	f4ZSynm9TlWufCxpLPrQJVwwGGLwtqGsKJQ2CYLGJikz9a+mKiaVyj2+9Iyg5qPcTMKsMirvsud
	OV2DZsImEpIII56uGIxlk8Rn1Fj1bE9utOsvAdWE85BCi6ympkn9YnWGpoLrYhmaWZzUIGoObsl
	rWxlXlhxosGlPeWhEmcZ061jMyUIJtk17uhTBpMuvzns4cHhZgZEq2IgGPSCww8oDPXh5KHAR1o
	atxW7kUjj2KBcHxb9wq/LsyUv7lM9svqE87NYZL0rxPqVAYfrFaG17I4OlF6EYO3WUU3cH2r0dq
	otsqqDqe9xId6Xyw2a2o/f8Ez0IJpFxPolzhloJ7V9SSYmq6ekXLS5lsEEe/EN0/Seeslam7hCY
	/3qc3AZDrkElF/OtATMRDqiQHAECtIznLTqIQIpJw9HLPNR0w6LwmLnXNwu+v/233az8IkfARyu
	1BOzoaenzB3k88tXY2c860p8K2vQp11yjNUD5hS1GZ9cWLTPgOpjJDRVsHLcITME3UFPvu1xtdg
	6jrNxvULYkUEjdNPhYz8pF3/gLgK+8nRqV1lW5Zq5kYtHGuUG+p/2sroU72DKGClmAA0n+19Glc
	ARGE=
X-Received: by 2002:a05:6000:2003:b0:4e8:cea6:2451 with SMTP id ffacd0b85a97d-4f00dbfd842mr5320152f8f.18.1797956695414;
        Tue, 22 Dec 2026 08:24:55 -0800 (PST)
Received: from mfleming-Dell-Pro-Max-14-Premium-MA14250.. ([2a09:bac6:37aa:278::3f:cf])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4efe6eb15bbsm14470322f8f.42.2026.12.22.08.24.53
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 22 Dec 2026 08:24:54 -0800 (PST)
From: Matt Fleming <matt@readmodwrite.com>
To: Andrew Morton <akpm@linux-foundation.org>,
	Marco Elver <elver@google.com>
Cc: Alexander Potapenko <glider@google.com>,
	Andrey Konovalov <andreyknvl@gmail.com>,
	Dmitry Vyukov <dvyukov@google.com>,
	Oscar Salvador <osalvador@suse.de>,
	Vlastimil Babka <vbabka@kernel.org>,
	Harry Yoo <harry@kernel.org>,
	Hao Li <hao.li@linux.dev>,
	Christoph Lameter <cl@gentwo.org>,
	David Rientjes <rientjes@google.com>,
	Roman Gushchin <roman.gushchin@linux.dev>,
	Catalin Marinas <catalin.marinas@arm.com>,
	Maarten Lankhorst <maarten.lankhorst@linux.intel.com>,
	Maxime Ripard <mripard@kernel.org>,
	Thomas Zimmermann <tzimmermann@suse.de>,
	David Airlie <airlied@gmail.com>,
	Simona Vetter <simona@ffwll.ch>,
	Jani Nikula <jani.nikula@intel.com>,
	Jan Kiszka <jan.kiszka@siemens.com>,
	Kieran Bingham <kbingham@kernel.org>,
	Omar Sandoval <osandov@osandov.com>,
	Caleb Kan <calebkan1106@gmail.com>,
	linux-mm@kvack.org,
	linux-kernel@vger.kernel.org,
	kasan-dev@googlegroups.com,
	dri-devel@lists.freedesktop.org,
	kernel-team@cloudflare.com
Subject: [PATCH v6 01/10] drm/locking: Zero the contended lock backtrace buffer
Date: Tue, 22 Dec 2026 16:24:42 +0000
Message-ID: <20261222162451.986282-2-matt@readmodwrite.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261222162451.986282-1-matt@readmodwrite.com>
References: <20261222162451.986282-1-matt@readmodwrite.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Rspamd-Server: rspam04
X-Rspam-User:
X-Rspamd-Queue-Id: BAB2A40012
X-Stat-Signature: uswzgwjihmx6u5hu48mfpwg8wx317n4f
X-Spam-Status: No, score=-17.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,
	USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-HE-Tag: 1797956696-136341
X-HE-Meta: U2FsdGVkX1+SUAp0eNdpiUE9ZeaZfmAEJqXJ7RDtBsVepU1znlEjcV+OtiGDJDL6m/3/t2BwRY/vhuS3PlGRQpdDbACmCZDK5xxx/1Np2CuR5TsEyAI3TuC1zuVsw/6zLRclPRrveJd0TkdpjSYNNfZ7IHSu5pDk5OvW8/NnibO0HrG5SNb8pTGlnGa/TnmT/9rg2ItIQsFN9+AqrNvcJdaghmPn0S8OnYnygq+33iy/OLdScKXBp7VDoSygTttE6eR3fh2qshy8qq+zft9SbWLeOvJlJUEZHl8ArWq1FNn0dMtWApvqTE/qNNPWvyV8aZDxbjabksgaUworR+71k2AXSIMmh7dpGZCCBFtaP7hI8dF3Bl7SBzncPbfNc8V6F1+8xNokLpyvM4ByQrug0qKpRnF+N2FjOojJyZamqRyxu8y85RNfDXprlbenroUouX3/7UCTLzP2cejvEfobYGkV/beq7PYZ6HdDVRiv++r+QEhzBrUKLSciACmgTUvOvUvgEnmEjRu91stQcldkTXpNfyY9eIa1eM0tM3jpqMcmz9AKi2KHTRmEc4//e4sDGkETHq+OMtKaJu3XNQVVcWUCnzJeyuaSrBSO7ZN6b+yshlVS2nCrCY2g+1mFDQTBXli0CLppARDgPtAFmGxTSdYrcYlNWcEgxFv9xd6F/dZjBv/nqywNXmuX4QPsE1rCaT48AOR3EsJ+faQRxgdGrT0dyn9XVkymtsU4BcV6SmoDPUnLfukt/QpDnmfeepnP1EbqY979wwNfKEyvh0cbSqHJS5EExVh+qodQEi1NoHlG8huaGwXg3jMSb8STnh4FckXTvMotNIRO5gF89YJgqzCxd9j4QYUWV5uMkSR2nk5qtvyIAbFEtdBrOvVsC9/87v6F5lEkiOm1KEyUJa4me9dTWsE1sIItAXRT9Wro2jTBv2JVrJfC5CaKV3GnR999LslxBw3DaOCIBfGDgVm
 MZmAV00+
 UCbmNC/2BscXS2LhI7Fng5Y9FbW6gZexg6vw/kNnnif8+lh/AbfPvjKp1VCYADcrjT6Zs2Ieg5Iauf7xSm0LZYj4VDXWh+IisOnBUqtelcWugMQXHSOGvr13evsX0kBqExQlChzq/DEC5hnxYNoHcO37A1ygH7CG4HyU8OgT4vVu6L8B0fKV16QsB3DBxTYMav4+MMxjXL9yThdq2MTOdkqi+01Y/KGVMMWQMa4NZBjULpW2nDSBCTh06tkrRUvKvEysCVtoeQpHlYskS/G7Ln6q0/dkp7TnzJxGGzE6mXg9vaoBDUZQkqvkT2O1abe4VR7XlzCsyFghFhFjK6fPkyvmD+67UMJubnSHtyeI1Ai0ynmXSkCEkMp+SekT7d+0ssNwyvC2tn2zcBYfWjkjSljAJoIVIWj5BXmXkGk+Ipj17I7TVqY0RXn4nAdFvlwhf5n7GrLPhKvT7DChtz3GahQoroD4HIo5Vj7j2A7TD58XW6BTIU6v5//7y+8A3576KNqgcmVfi+EHraSIlcgqgMfD3BttITU6/ZGUA2haA+ba9J8j/D9fTnkJqXUXwz89o6nyJ7pr+N1KOtFZiLTHStyvSccmZvIDHHkH59QaAcA0tGVe1OkT/Vsd4XKHfSddYXVq8o3u5ud5AkuGaXAB9U2MD4CR3AqK3C1tAosRm/kA0h2Q=
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

From: Matt Fleming <mfleming@cloudflare.com>

__drm_stack_depot_print() prints its buffer with %s. If the GFP_NOWAIT
stack depot save failed, the handle is 0, nothing is written to the
buffer and drm_printf() prints uninitialized memory.

Allocate the buffer with kzalloc() so a missing trace prints as an
empty string.

Fixes: cd06ab2fd48f ("drm/locking: add backtrace for locking contended locks without backoff")
Reported-by: Andrew Morton <akpm@linux-foundation.org>
Signed-off-by: Matt Fleming <mfleming@cloudflare.com>
Reviewed-by: Alexander Potapenko <glider@google.com>
---
 drivers/gpu/drm/drm_modeset_lock.c | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/drivers/gpu/drm/drm_modeset_lock.c b/drivers/gpu/drm/drm_modeset_lock.c
index e14814c30d8c0..c8efa89c69daa 100644
--- a/drivers/gpu/drm/drm_modeset_lock.c
+++ b/drivers/gpu/drm/drm_modeset_lock.c
@@ -98,7 +98,7 @@ static void __drm_stack_depot_print(depot_stack_handle_t stack_depot)
 	unsigned int nr_entries;
 	char *buf;
 
-	buf = kmalloc(PAGE_SIZE, GFP_NOWAIT | __GFP_NOWARN);
+	buf = kzalloc(PAGE_SIZE, GFP_NOWAIT | __GFP_NOWARN);
 	if (!buf)
 		return;
 
-- 
2.43.0


