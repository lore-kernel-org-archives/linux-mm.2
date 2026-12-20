Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 022D9606A32F
	for <linux-mm@archiver.kernel.org>; Sun, 20 Dec 2026 10:05:00 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=QeMuw0zn
Received: by kanga.kvack.org (Postfix)
	id 69FDC6B05B7; Sun, 20 Dec 2026 05:04:58 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 677506B05B8; Sun, 20 Dec 2026 05:04:58 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 58C766B05B9; Sun, 20 Dec 2026 05:04:58 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0010.hostedemail.com [216.40.44.10])
	by kanga.kvack.org (Postfix) with ESMTP id 3217F6B05B7
	for <linux-mm@kvack.org>; Sun, 20 Dec 2026 05:04:58 -0500 (EST)
Received: from smtpin22.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay10.hostedemail.com (Postfix) with ESMTP id 8BACFC1113
	for <linux-mm@kvack.org>; Sun, 20 Dec 2026 10:04:57 +0000 (UTC)
X-FDA: 85563927834.22.3013C27
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
	by imf13.hostedemail.com (Postfix) with ESMTP id D2D192000F
	for <linux-mm@kvack.org>; Sun, 20 Dec 2026 10:04:55 +0000 (UTC)
Authentication-Results: imf13.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=QeMuw0zn;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf13.hostedemail.com: domain of a.hindborg@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=a.hindborg@kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1797761095;
	b=smf4le6hdC16Rabfedajl2cYMy8JoO+4x0F9F9FqUBdV0MFxAp/AX2FILN9886LVASsf/o
	C350xtuFznAGoSVP6Pn+kucUMDVo+1UoAMucuqrdY1gE5XDGTWhnaEG71LyGrOqZraNV8k
	5SQure3HhLTF1MlxcQQy/eRc3s6yHpE=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1797761095;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=ja4VmhpR1HLn1/Gsk7iN1Rapk1oFfpHhKe02m94Kgi8=;
	b=6Vr+SqSTUTuE1Hw7a1euURcB4DfWdwAsaXQ+mD8QQE1RTDLfnIbrmtkQ0QwKsPx0Cm+7Y3
	9amBL0hdXlaIq48RplTcWkgp1rkFljkWlK83IW3JaeFRbDj5CLVWadRJqAcaRfZKzF6Biy
	Z3BZNxESsFboZzzMwKDhqCg8dSntyUk=
ARC-Authentication-Results: i=1;
	imf13.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=QeMuw0zn;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf13.hostedemail.com: domain of a.hindborg@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=a.hindborg@kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id 130F761221;
	Sun, 20 Dec 2026 10:04:55 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 642701F000DC;
	Sun, 20 Dec 2026 10:04:48 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797761094;
	bh=ja4VmhpR1HLn1/Gsk7iN1Rapk1oFfpHhKe02m94Kgi8=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc;
	b=QeMuw0znVpyRs54xVfof2K6xMZq6F1Z+DUsK18MlFM8hltiwoKaf3VWlQY46NfCdY
	 wkNDRNHXC8uJ2657jxnKshUqZ7l45vOafQ4el5IHSSwy3MV4bq2fJjUxGBDpR9CnnZ
	 7k1W13SytfNXmvSrEiyCxrJjWHl+jBNT3cr2C3KwKnm0PYoReplMBIsqUnXjW9SAom
	 WZhzK2Qs8DaLiQU7DMMKBMD2Wu5q5c+Y0HvwOvY7JQHBc1LRQj85mH4I36zWmU+11w
	 m4fgCYYsQVEgF+1JDeVQGmYTxqIyGO1NtvunCBbhdB8Jbs4mtUkG7ZGBrerLjdiuDO
	 4/ghSCZHxCO8g==
From: Andreas Hindborg <a.hindborg@kernel.org>
Date: Sun, 20 Dec 2026 11:04:02 +0100
Subject: [PATCH v8 1/9] xarray: move xa_zero_to_null() to the header
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261220-xarray-entry-send-v8-1-c04255faf9f8@kernel.org>
References: <20261220-xarray-entry-send-v8-0-c04255faf9f8@kernel.org>
In-Reply-To: <20261220-xarray-entry-send-v8-0-c04255faf9f8@kernel.org>
To: Tamir Duberstein <tamird@kernel.org>, 
 Andreas Hindborg <a.hindborg@kernel.org>, Miguel Ojeda <ojeda@kernel.org>, 
 Boqun Feng <boqun@kernel.org>, Gary Guo <gary@garyguo.net>, 
 =?utf-8?q?Bj=C3=B6rn_Roy_Baron?= <bjorn3_gh@protonmail.com>, 
 Benno Lossin <lossin@kernel.org>, Alice Ryhl <aliceryhl@google.com>, 
 Trevor Gross <tmgross@umich.edu>, Danilo Krummrich <dakr@kernel.org>, 
 Daniel Almeida <daniel.almeida@collabora.com>, 
 Alexandre Courbot <acourbot@nvidia.com>, 
 =?utf-8?q?Onur_=C3=96zkan?= <work@onurozkan.dev>, 
 Matthew Wilcox <willy@infradead.org>, 
 Andrew Morton <akpm@linux-foundation.org>, Lorenzo Stoakes <ljs@kernel.org>, 
 "Liam R. Howlett" <liam@infradead.org>, Vlastimil Babka <vbabka@kernel.org>, 
 Harry Yoo <harry@kernel.org>, Hao Li <hao.li@linux.dev>, 
 Christoph Lameter <cl@gentwo.org>, David Rientjes <rientjes@google.com>, 
 Roman Gushchin <roman.gushchin@linux.dev>, 
 Uladzislau Rezki <urezki@gmail.com>, 
 Sebastian Andrzej Siewior <bigeasy@linutronix.de>, 
 Clark Williams <clrkwllms@kernel.org>, Steven Rostedt <rostedt@goodmis.org>
Cc: rust-for-linux@vger.kernel.org, linux-kernel@vger.kernel.org, 
 linux-fsdevel@vger.kernel.org, linux-mm@kvack.org, 
 linux-rt-devel@lists.linux.dev, Daniel Gomez <da.gomez@kernel.org>, 
 Philipp Stanner <phasta@kernel.org>, 
 Mukesh Kumar Chaurasiya <mkchauras@gmail.com>
X-Mailer: b4 0.17-dev
X-Developer-Signature: v=1; a=openpgp-sha256; l=1779; i=a.hindborg@kernel.org;
 h=from:subject:message-id; bh=QDTPspp3KeFkvvX4O7Ngr1/XlQktOarzcQoKp3BmRgw=;
 b=owEBbQKS/ZANAwAKAfpQKQiqxb3QAcsmYgBrJ6gbcsorn9/ToVnY0i1Z0kQP9jaJiGkWyZ41F
 3s1RmuTk7aJAjMEAAEKAB0WIQRXitnI2WZ2JirAaob6UCkIqsW90AUCayeoGwAKCRD6UCkIqsW9
 0BdgD/sHT6EwJHc7UBagacK6FobvMv3JS08RO8JFDSD1dAuTnwZKE2QmP4gapt3jp22QbffCIXP
 EqQE0b+36JYVFzIoLMYFqsrqzAue5ezcgdBfCA9Q8s75gj2y3iPFDrJPXRlMuQoJMJzejLzpLpD
 AzEc5lTjLla3/aLR8n50mUggYzVNFomYINWRQwXTlUBCyLHGYQlTqZg0NOfBGMb52Y7zEXh3gDn
 +7qMqzG9a/vM5f4tK5AiNP0jFixjnlgwAd+xgtujVVQ6vuSFK3LA39R28qffo0zVheB9ZaOGzQr
 JQ6OLsQGHWMaFRN5M9zbQcdEkVLevYk6EAy0J4ATfk5IszSV6ys7Onm1dhwk3oJRiO2YVekPXNd
 7tXjrOn0MKBjb5KKFhzUBd8yArXVtC7tpRWK3PfnWwW2cxAR9DKgEtReGOMBysvUyLfkxdvObTQ
 e8guJPXDpW0vfnxa3ODvPE20K99LT8FF3c05KAF1ltPHaYJJ896buUvAfgF3hp17FE5+aCFGyBx
 LaUttgurOHbg7JsZueSBin06Ihw4LTbAlXyjza+jy/q7SOxT3Uo2wHv5qes7Lqbd3pNZgkXaixb
 +IqjQ3rvMi1hW0B6sRq5JdVQRz9xYyUYPuwucy7usZDQigtKdpGLVkcwRjL7EMpXOHX0IamgWtc
 BsBLKvxS6EdMQsg==
X-Developer-Key: i=a.hindborg@kernel.org; a=openpgp;
 fpr=3108C10F46872E248D1FB221376EB100563EF7A7
X-Rspamd-Queue-Id: D2D192000F
X-Stat-Signature: g3i317trke76xkwbquhddm3kgcych3mz
X-Rspam-User:
X-Spam-Status: No, score=-20.3 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Rspamd-Server: rspam08
X-HE-Tag: 1797761095-10891
X-HE-Meta: U2FsdGVkX18fteNXXUJdZn6MPHqi1WtmD8JMvMvLorFi7ovXmqr8BPUHiH4mx0HDHXEfLRuCANFL3r6ZB/4NlZRNN6Ky2uS2bkEfsIRCzGW2oTKIZwttw0+pRgc9SUOQC16paQ9CC4px/gAmk617AltGFt637Qs66PJCxF/VCb5m33G6dsgqyPWvc8GoSrlsuzGdssWTthjikVdsI1if30MQn8xKheqBOfGWUjsMpgZ0ddKiREGNPF4FDisPYRSa6Tpgcrl5r9nefBfrSySQrfPsDoOFbr1D8dmz1ocRiJJXpMZoCjwEt7CaKYOVlYy4S5x07NPFzviDhHGSoDo42ioNO+OJ5YgC/ddY7d4jTJr40y8nEen+uif+1rkGtHWNjwMgyk0tpC+GdhrylSErKz+c8LcxXwh5wIcHHNC08u4GrVkCxQqWlx+ft0KBbTztjQZJeQguWzfzP9oDBKCvdlBaNYvrBXT9qMF0CdbKmCBt1h+dGCFqaX/93G8el2APuHum3wOsI0BGDhYgDf1pzyRRlcOXBDfbRKnvcLEW4j+206ArIEVKmuKZSnAyFMQ1tVcM7/0w+E20EOw2FfwrkhB6LZRJJ/ftXiIZeyhDrK5O32DCEK+BRGQepOzNMLZ/RclXIRvRXmvJrNfWHSDNoAnaB/YytHE7yCkySdKBz05TJxqYq5jCxNP+jtRUtZ/vxeAVtfo8tOW5H8yRrmTyiPfOJo5JtXh63s7I69ZMpjl87s05N6lxvsCXthJCTM6CEVuCBHReqVsOvbd2Mx0HD1BzbTTxYfL90wGfupxWQHmDtycta6zrUiBNWdmYPSZB4f6TuyB2gdkvhkeFe4p0CnrjAQ/20ZkoUcLOfZRXTYs3UDL6f4qkoN0hZCEe9iUre1/RfSuPLBYsmiZDRl3+4RXwofAJNS/WQ83QpF/yY0cTdirEPWk7AwWKsey0DwIHno9wtHBZ5E3ucVTwBQl
 eNvCd4nD
 CFegjMBbTFzL81AfKv4ylOqCIKcwf7dKJFazYnoDd7E4r4jy6QObDjDeyujaEr7sVUoM/sEB8b97mWJkLY8+w/Gd/MXTfJ4iMgkLlp2BIf+MX5LPU/S1uSOO0xGLZGyI5/fp00MgtYAtlsbVa5++W8Tz5biIKgcqH+/pHh+3gQR0+yfD6Nmyaj3nRzmAkMU+0fLTwPgtXvNm1Nc5Mh/vN/7mumsGsJtA6nPcLZGyVgtii0VIr7/WYIuvwn9uykNK6zDrZomUSJf3nglxIDHtyW/hAVB5sbsro5XPc88JH0TlqhwmXJ269hl7E5A3cdQJLp5HJqdnV+gDV2gas+bje7Y3HFsgYI0u5Hlo4eYID6RFzycwZm80nEF/m5qZrprO/pNFjrJ+XNcQ39pZUan7AZR7tmcLhsqddBYqBRPePvhzgp+ItetFk+tSZzUYxi9FQbQ01rz7oiPhJx180VWwD30At4rasd+7e+VUkhWUZ4pDsDamd01ZogHz+HjoooqSpfOrAcQAfwGqXnRE=
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

The function xa_zero_to_null() is a static inline function in
lib/xarray.c, where commit 74e2712b14e3 ("xarray: extract
xa_zero_to_null") added it. Upcoming Rust XArray changes need to call it
from a Rust helper function. Move it to include/linux/xarray.h and add a
kernel-doc comment.

No functional change.

Suggested-by: Tamir Duberstein <tamird@kernel.org>
Reviewed-by: Philipp Stanner <phasta@kernel.org>
Signed-off-by: Andreas Hindborg <a.hindborg@kernel.org>
---
 include/linux/xarray.h | 11 +++++++++++
 lib/xarray.c           |  5 -----
 2 files changed, 11 insertions(+), 5 deletions(-)

diff --git a/include/linux/xarray.h b/include/linux/xarray.h
index be850174e802..a4b53bd4fc13 100644
--- a/include/linux/xarray.h
+++ b/include/linux/xarray.h
@@ -191,6 +191,17 @@ static inline bool xa_is_zero(const void *entry)
 	return unlikely(entry == XA_ZERO_ENTRY);
 }
 
+/**
+ * xa_zero_to_null() - Convert an internal zero entry into a NULL pointer.
+ * @entry: XArray entry.
+ *
+ * Return: %NULL if @entry is a zero entry, @entry otherwise.
+ */
+static inline void *xa_zero_to_null(void *entry)
+{
+	return xa_is_zero(entry) ? NULL : entry;
+}
+
 /**
  * xa_is_err() - Report whether an XArray operation returned an error
  * @entry: Result from calling an XArray function
diff --git a/lib/xarray.c b/lib/xarray.c
index bfe7bef80f34..cb6e961b4e99 100644
--- a/lib/xarray.c
+++ b/lib/xarray.c
@@ -437,11 +437,6 @@ static unsigned long max_index(void *entry)
 	return (XA_CHUNK_SIZE << xa_to_node(entry)->shift) - 1;
 }
 
-static inline void *xa_zero_to_null(void *entry)
-{
-	return xa_is_zero(entry) ? NULL : entry;
-}
-
 static void xas_shrink(struct xa_state *xas)
 {
 	struct xarray *xa = xas->xa;

-- 
2.54.0



