Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id E83D5606A325
	for <linux-mm@archiver.kernel.org>; Thu, 10 Dec 2026 17:58:30 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=oFs2JFKG
Received: by kanga.kvack.org (Postfix)
	id 0CF0A6B08F3; Thu, 10 Dec 2026 12:58:30 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 080096B0911; Thu, 10 Dec 2026 12:58:30 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id ED9FF6B0912; Thu, 10 Dec 2026 12:58:29 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0010.hostedemail.com [216.40.44.10])
	by kanga.kvack.org (Postfix) with ESMTP id CD1336B090F
	for <linux-mm@kvack.org>; Thu, 10 Dec 2026 12:58:29 -0500 (EST)
Received: from smtpin04.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay10.hostedemail.com (Postfix) with ESMTP id 4FF83C0800
	for <linux-mm@kvack.org>; Thu, 10 Dec 2026 17:58:29 +0000 (UTC)
X-FDA: 85528833138.04.1A5BB91
Received: from mail-wm1-f72.google.com (mail-wm1-f72.google.com [209.85.128.72])
	by imf02.hostedemail.com (Postfix) with ESMTP id 7C6F38000F
	for <linux-mm@kvack.org>; Thu, 10 Dec 2026 17:58:27 +0000 (UTC)
Authentication-Results: imf02.hostedemail.com;
	dkim=pass header.d=google.com header.s=20260707 header.b=oFs2JFKG;
	spf=pass (imf02.hostedemail.com: domain of 32-YaawoKCHQnVgffWXgjlYggYdW.Ugedafmp-eecnSUc.gjY@flex--vdonnefort.bounces.google.com designates 209.85.128.72 as permitted sender) smtp.mailfrom=32-YaawoKCHQnVgffWXgjlYggYdW.Ugedafmp-eecnSUc.gjY@flex--vdonnefort.bounces.google.com;
	dmarc=pass (policy=reject) header.from=google.com
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796925507;
	b=XL4gWZg2AjX5XFRMM/aFdr8Vr0O5e0ITCIF/xaSjNiHx4bAcrha4x2btqTzqw98LzEHmGb
	+ad+vxA2jOOAYnprrPaIjH/h+J6/8OhWqHQCugUTr35eanDrDdIQEg5GLkQ/4Tv05G4tmb
	v/GPTU9kmAE2zIWhdub6zzLaA93ONfs=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796925507;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=yXiiywiOulW7bagSOlu1vTvJpsDSOyFyLg7v7LpQdYI=;
	b=TGOWaGHAuOqeAUHub66hf1snQJiFn/eH9+AjKDD+N3ZuUD8uQGO7KumD6gK6IIieQOyE7m
	yR9JDhSGF/aKcKYGuyaI5pu0Zj3VOn6y/rw3jNBHgUb1to4KIjM8YWBziXq6PqGSPhngxv
	eSPhUnZzX16UBFv2ulF/aB8T4NPOx9E=
ARC-Authentication-Results: i=1;
	imf02.hostedemail.com;
	dkim=pass header.d=google.com header.s=20260707 header.b=oFs2JFKG;
	spf=pass (imf02.hostedemail.com: domain of 32-YaawoKCHQnVgffWXgjlYggYdW.Ugedafmp-eecnSUc.gjY@flex--vdonnefort.bounces.google.com designates 209.85.128.72 as permitted sender) smtp.mailfrom=32-YaawoKCHQnVgffWXgjlYggYdW.Ugedafmp-eecnSUc.gjY@flex--vdonnefort.bounces.google.com;
	dmarc=pass (policy=reject) header.from=google.com
Received: by mail-wm1-f72.google.com with SMTP id 5b1f17b1804b1-4ba078abd78so616265e9.1
        for <linux-mm@kvack.org>; Thu, 10 Dec 2026 09:58:27 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1796925506; x=1797530306; darn=kvack.org;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=yXiiywiOulW7bagSOlu1vTvJpsDSOyFyLg7v7LpQdYI=;
        b=oFs2JFKGurkZ4kjWvIWFf76aYe44bQ7eqR3d2CcsZZvlaQz3mxUaS4XZMmfOvmqZ0A
         aOKATuHEBKmn4o2qpq33OKW2PAOfpKH2l1oRcrTD0NKpjcYmT69Dy7HV+q0WTuQszOQP
         9u4sCelS2c//hUJ6sBOaDWP2TRVuyP9t3ZOtWj79NgS1y8tcTo25M71iFEkodDvq4rkz
         nUxven+Ro8tHftdhRhrRC2bI7uNiZ/gajvzeOp0rpjDYTMIjpquSbw+tyX6XnuuIQ1No
         u+AAWM4GkGZSlNtZaGfgMvGt2EalSPXtFufWjmaXH592hAj/dseDPHkLz1GKZbeT3fy5
         /Jug==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796925506; x=1797530306;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=yXiiywiOulW7bagSOlu1vTvJpsDSOyFyLg7v7LpQdYI=;
        b=2svINYxL68ANeI7GwFVirgbLSp64cimNm7VO/+w9U1XwTlhezXAbitTnlVdvvhj/eb
         uepomCX1QwXlFl9IuerUthZ3FpxSO8iIi4e695Syi/1SHK3KTXElNuMC6jr40CdHADag
         hxz/bnb/uOGvo0VXrFB0iG5LvFwaXhJwhZo870YP/NpwUKhLtgAZVZ6B18SCb2LZbTgz
         pP0p6nwpQec6Rud783jjO4wemZoANO/p/90KmCCtEanSpyrgcM06bT+mjl3HWXTk6j3t
         /+agPwEyY2enLI75S4JfnPKV1zjMIrtQ+W+R4TehrA1zC9wd5h3uwbza0kGJ5Wc40xu4
         sGJQ==
X-Forwarded-Encrypted: i=1; AL+hErGY0H4XIlQ3BDLS1EJiQ+wZ9m1FjiJ6DywfEM9H6pKOK7MOcImJ6M+IFy8FyemJxAiTPKmRjBXBqA==@kvack.org
X-Gm-Message-State: APuU4Z8uuElITJbSJuKPtdEeA2JOnbKjmr0+LJkJD94WdoItj07eretU
	kAKUlIKpVEHnC0m5RCuIE7yc3HxhH/zHe6dxPyvmPE8xUO+lQHcuN+bEhDWbdxBzihrfDdIi0j+
	WGi1rXaqNXWTJGrROW4PINw==
X-Received: from wmbc19.prod.google.com ([2002:a7b:c013:0:b0:4a1:f1e1:c6d6])
 (user=vdonnefort job=prod-delivery.src-stubby-dispatcher) by
 2002:a05:600c:354b:b0:4bb:679a:86ee with SMTP id 5b1f17b1804b1-4bc27a4e4c5mr1805045e9.29.1796925147338;
 Thu, 10 Dec 2026 09:52:27 -0800 (PST)
Date: Thu, 10 Dec 2026 17:52:04 +0000
In-Reply-To: <20261210175209.224169-1-vdonnefort@google.com>
X-Archived-By: <archiver.kernel.org>
Mime-Version: 1.0
References: <20261210175209.224169-1-vdonnefort@google.com>
X-Mailer: git-send-email 2.56.1.987.g2ec0ab4260-goog
Message-ID: <20261210175209.224169-5-vdonnefort@google.com>
Subject: [PATCH v4 4/9] dt-bindings: reserved-memory: Add lendable-dma-pool
From: Vincent Donnefort <vdonnefort@google.com>
To: catalin.marinas@arm.com, will@kernel.org, rppt@kernel.org, 
	akpm@linux-foundation.org, m.szyprowski@samsung.com, jenswi@kernel.org, 
	robh@kernel.org, krzk+dt@kernel.org, conor+dt@kernel.org
Cc: mark.rutland@arm.com, robin.murphy@arm.com, ryan.roberts@arm.com, 
	sumit.garg@kernel.org, sudeep.holla@kernel.org, ardb@kernel.org, 
	thierry.reding@kernel.org, david@kernel.org, danielmentz@google.com, 
	linux-arm-kernel@lists.infradead.org, linux-mm@kvack.org, 
	iommu@lists.linux.dev, op-tee@lists.trustedfirmware.org, 
	devicetree@vger.kernel.org, linux-kernel@vger.kernel.org, 
	Vincent Donnefort <vdonnefort@google.com>
Content-Type: text/plain; charset="UTF-8"
X-Rspamd-Server: rspam12
X-Rspamd-Queue-Id: 7C6F38000F
X-Rspam-User:
X-Stat-Signature: 4mzq9z1em8c49qtdk6m7osdaqek1h619
X-Spam-Status: No, score=-26.7 required=3.0 tests=BAYES_00,DKIMWL_WL_MED,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_GIT,USER_IN_DEF_DKIM_WL autolearn=unavailable
	autolearn_force=no version=4.0.1
X-HE-Tag: 1796925507-905335
X-HE-Meta: U2FsdGVkX19AK7ugjDgXMpVtNgHtS/HKlv9Y7LTzJwEm3E6a6hUUscXlaVugV7hXJSigyqLjagWQJ77Z8oiVUTwSX/hrSYP0YCQdmNlpykXg5Lz3548YKKyDYPMwzT8NIJqziaCryMkST2zWDYtdeRzBHP/mzHN1HT+OmFhE4BKSf2qQYSKfkzPDYhtXQw8mYZdK6wZJWzo0vO8O/z5J+/JwvA929MwZHZDevU5DFlFZUllGt2eifwDbRabFgdsPRHotAia0CiJi2LPWAbQjVVdp0qcNkuAqUaDc6pZVTzPpkMOp8P8Pr89IdZcN5GwZvJTa8LIzhO9mtqRyKIca2MdMLs4c7OsNgoWdMqgKba8QAc35kIq+aSi4L8EO+eoPQlsGb3IgdfNms2tRodxTTKZBFAMxOB3TKSbbBQquntBUPgLykBE2R09HI7ESGSDlZLwXMkVYy00ceNFWhL6p1q80cFFmbOe2tli0lp8dH/58H9MoQcOPndyKw1ESyrsJOTf5Ev+u6gLljz7zY3vxsSB6aZUqhpaRFokHU/S6LOdkKTnO5jRW3Tk8ANR0vj+PZYa68BaCs7WDBCynSaMCdWSkzXKSXU4DkLR8HqF/BDAhYriEeiqePOnoQ9OCeu2E+afdp+25UWz068TJ5Zl8wqFo6pOsqf49W1jSvfUgCUapKDq3rICyaRXavZrP3JJoDkO/PmfZJMvmh6GD2oGlkHXJgLY9KiqwKDNM1tz4FPgEHIdPWdtuO8Q0WFYkoSHs4knbvOB/JJ4fPn2hUiujDVIhA8ZMEzKhO/6azJO+kjS4XaUQwjeeV63ledUUABNTVngfphk0PG7tq+Hc+nKm5JDYo+tOgW6hg/9G9KcmVDKzInvvO1BtZBRtqaxk4gOLWtoIoZBkMIMtjBv4rIK7b3umZa0FqtWdmc8kuXegTO97nYOBcucpV1rleC2P45SlerUmtxlkx42y2XoVfWy
 FVEclfLI
 xLCN82rGDC+uRW+ZjfUEV3BphhTvXLICU6daHn3eblxqXiPjpZL6vmdHetdpNSTpBhTYwnGRb6aSe17mFG9gW6dQkDj6VASpVrP3BBoauMEDXjYJB3iq5ndDsWA5YCepID0XCDIKJ4im2Hr973KlLG4tdJW/c+6DooETvNAbdAXnXsWbdAYA2e531eu6nFNX25p3uzVvGALz4vPtmxeegGYMRlsG31xejAXKjNhy9rPm/fRORPqgtAa/sbH/ktijuCr75ofPI8NgksDbOuwJ81V7DTzCPxY4YBTAeEA52uBpzwG6tUWqcVMz415lfYXFKOp9W/wc9S9eykZnm2fDC87clFAjyqHCqzqur9mGuO5hvbxB7LkUCGynOrl6Gs9I36bvDWWrHsUzlcpcOgM4NqKsd/H1XRZfS78WprlUPTYKhDHgG9VYWoOQhF84glzWo8J24Nr6jqC3ThAHyU+BUgIeNh7EKfNDqCBaN+k1sYlV4fiVIE1NCNlTv436tyL6nlhpCbx859L+x5dqZnO5M+DOa1uasqIjKs12tIhXl5hIGVJq/Ae12q80QiKkxV5x/UiSxFUhvX40ivHI/xmnOEXq+A6GUtrxj5H2v79m75X8LGjuCR6BSaEYpOlVLBlnSbVBXOeZFVUxLPkaJsK3xpMy/3gpEdzsHVUDijT0txlDfJCBRtk6GZ4zQaxnLBR7Dh+f+m5Ek3Zuxo54388k2om5eBPjmhfMLZ412LRaMn+sjRiG/+f/5VI7GmRhv/dzOGutg/iUQ0dDH/0kBF/x77VRolbFeOaquIxmlcOFtE6uOMpFxLuBu1vjMoj4jyQjGrDMpOl9l1SGR0inAd81VbG2IV4FeiUSNDG7KhEqHXTZWVRTtev1lBOL/+6+6D65ufUs2k6CS3KZDsADvuNWSKrW2sUxx/O/okARcYSDryvX6VeIQH6NdwwUYaxhr9m4Z/+jQGcHDPHZKIygIh9qz/CR2iEU6
 YpQPsoiw
 gGyOxz/Li7K6mFbh/Y6LUKKPSnWSD0cWaPRysadiWH9f/2hV0V35WEdbq3wUZgh2EYF1D0o8JIxklAm2qE5bjAR1/iizAn+Rpp6eLcZsum6D+sONK4BrRRHY81vIE7LKwL0yIX6Bdl87PRJUF3ijnWwxZ+FASxCHZcZZB5OXEfIIVesU6Occng==
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Add bindings for the "lendable-dma-pool" reserved-memory CMA pool, used
to dynamically unmap pages from the kernel direct map before lending
them to a secure world.

Reviewed-by: Rob Herring (Arm) <robh@kernel.org>
Signed-off-by: Vincent Donnefort <vdonnefort@google.com>
---
 .../reserved-memory/lendable-dma-pool.yaml    | 58 +++++++++++++++++++
 1 file changed, 58 insertions(+)
 create mode 100644 Documentation/devicetree/bindings/reserved-memory/lendable-dma-pool.yaml

diff --git a/Documentation/devicetree/bindings/reserved-memory/lendable-dma-pool.yaml b/Documentation/devicetree/bindings/reserved-memory/lendable-dma-pool.yaml
new file mode 100644
index 000000000000..6c9aef45eff2
--- /dev/null
+++ b/Documentation/devicetree/bindings/reserved-memory/lendable-dma-pool.yaml
@@ -0,0 +1,58 @@
+# SPDX-License-Identifier: (GPL-2.0-only OR BSD-2-Clause)
+%YAML 1.2
+---
+$id: http://devicetree.org/schemas/reserved-memory/lendable-dma-pool.yaml#
+$schema: http://devicetree.org/meta-schemas/core.yaml#
+
+title: /reserved-memory Lendable DMA Pool
+
+maintainers:
+  - Vincent Donnefort <vdonnefort@google.com>
+
+description: |
+  This indicates a region of memory meant to be used as a pool of DMA buffers
+  that can be dynamically unmapped from the kernel direct map (e.g. before
+  lending to a secure world such as via Arm FF-A).
+
+  On architectures where the direct map cannot be arbitrarily modified at
+  runtime (such as arm64 without rodata=on), the operating system ensures this
+  pool is mapped using last-level (PTE) page table entries.
+
+  The reusable property must be set, and no-map must not be set.
+
+allOf:
+  - $ref: reserved-memory.yaml
+
+properties:
+  compatible:
+    const: lendable-dma-pool
+
+  linux,cma-default:
+    type: boolean
+    description: >
+      If this property is present, then Linux will use the region for
+      the default pool of the contiguous memory allocator.
+
+  no-map: false
+
+required:
+  - compatible
+  - reusable
+
+unevaluatedProperties: false
+
+examples:
+  - |
+    reserved-memory {
+        #address-cells = <1>;
+        #size-cells = <1>;
+        ranges;
+
+        linux,cma {
+            compatible = "lendable-dma-pool";
+            reusable;
+            size = <0x4000000>;
+            alignment = <0x200000>;
+            linux,cma-default;
+        };
+    };
-- 
2.56.1.987.g2ec0ab4260-goog


