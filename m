Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 4D9AF606A332
	for <linux-mm@archiver.kernel.org>; Wed, 16 Dec 2026 10:14:42 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=amazon.com header.i=@amazon.com header.a=rsa-sha256 header.s=amazoncorp2 header.b=Suzozv4U
Received: by kanga.kvack.org (Postfix)
	id 0A74E6B05C6; Wed, 16 Dec 2026 05:14:40 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 054996B05C7; Wed, 16 Dec 2026 05:14:39 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id D50AA6B05C8; Wed, 16 Dec 2026 05:14:39 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0016.hostedemail.com [216.40.44.16])
	by kanga.kvack.org (Postfix) with ESMTP id ACD856B05C6
	for <linux-mm@kvack.org>; Wed, 16 Dec 2026 05:14:39 -0500 (EST)
Received: from smtpin25.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay08.hostedemail.com (Postfix) with ESMTP id 3BABD140616
	for <linux-mm@kvack.org>; Wed, 16 Dec 2026 10:14:39 +0000 (UTC)
X-FDA: 85549437078.25.9BD0E12
Received: from pdx-out-004.esa.us-west-2.outbound.mail-perimeter.amazon.com (pdx-out-004.esa.us-west-2.outbound.mail-perimeter.amazon.com [44.246.77.92])
	by imf08.hostedemail.com (Postfix) with ESMTP id E8E5216000A
	for <linux-mm@kvack.org>; Wed, 16 Dec 2026 10:14:36 +0000 (UTC)
Authentication-Results: imf08.hostedemail.com;
	dkim=pass header.d=amazon.com header.s=amazoncorp2 header.b=Suzozv4U;
	dmarc=pass (policy=quarantine) header.from=amazon.com;
	spf=pass (imf08.hostedemail.com: domain of "prvs=8037e1a14=graf@amazon.de" designates 44.246.77.92 as permitted sender) smtp.mailfrom="prvs=8037e1a14=graf@amazon.de"
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1797416077;
	b=OwJsRnYPDanQQvfA/6kNjHnR8qHUlkunsIJs6o69lAbMgm/n+cU8cBIlTY+omVVFVUblfD
	DHbE+IOCm8e318rDqkac73pegspHUdjrgyXZfHgq8aVWeOWFdWeNWIbonHbv2YrRPBgi89
	90EMvqfUhbbN8QElIIUJjyAiC30krio=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1797416077;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=CLGlG6WfcS1FrS5BdRuF2Q2zUqP1Em/wY4EoYDaTXQo=;
	b=GZjcIk3CSDpIOxWJwAJ4jkiit3ooWFelYf0kVRAIrLPrG7e3QxdvQS2vmP3DrirJ7FdXFZ
	YQl2F/1dUFH9MrOlT8KOu/KyeJuL7vwsN66F512M9oKAaKZdCFzmmh++flmg56Kdbo4N+9
	wYe9sbWC2BCapKdMEyP66y88aW5qhdM=
ARC-Authentication-Results: i=1;
	imf08.hostedemail.com;
	dkim=pass header.d=amazon.com header.s=amazoncorp2 header.b=Suzozv4U;
	dmarc=pass (policy=quarantine) header.from=amazon.com;
	spf=pass (imf08.hostedemail.com: domain of "prvs=8037e1a14=graf@amazon.de" designates 44.246.77.92 as permitted sender) smtp.mailfrom="prvs=8037e1a14=graf@amazon.de"
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=amazon.com; i=@amazon.com; q=dns/txt; s=amazoncorp2;
  t=1797416077; x=1828952077;
  h=from:to:cc:subject:date:message-id:in-reply-to:
   references:mime-version:content-transfer-encoding;
  bh=CLGlG6WfcS1FrS5BdRuF2Q2zUqP1Em/wY4EoYDaTXQo=;
  b=Suzozv4UwS3tZir52w7Es6LFf6CEcDDB6uhG1eAjwlZIMzSt+rgg3umd
   R3gJ2DZ/kjqXSqM/5FITgS6otMoq0wKAgBSB5c0mYSkn9c+Dfjqfoayhn
   symfvwh47FH+sllFoQjyUW461jKQLCWmdI/2P8VaYkflcGdHoz2LInC5d
   hqAon+NyOjtry6GrJhs1w8chYqAM9wXS2m8dbNDYnRTKbJSNrQhAZYGO2
   m/CIXeVPcCEU+Jvl7l63Pdhpkegs+KjrzpKTJ4DPrDYz+0gm1YCzn4sAk
   3eyyENCm9Mf7CTytO2G1f5BbZq+f9MCtfUQq21QWmDF3Aig1qHVlZFqf6
   Q==;
X-CSE-ConnectionGUID: yuEC6B+MReu9VBL5y0XIsA==
X-CSE-MsgGUID: bMbPIQu/SAW4PzECYm71hg==
X-IronPort-AV: E=Sophos;i="6.29,106,1794873600"; 
   d="scan'208";a="37094315"
Received: from ip-10-5-6-203.us-west-2.compute.internal (HELO smtpout.naws.us-west-2.prod.farcaster.email.amazon.dev) ([10.5.6.203])
  by internal-pdx-out-004.esa.us-west-2.outbound.mail-perimeter.amazon.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 16 Dec 2026 10:14:35 +0000
Received: from EX19MTAUWC002.ant.amazon.com [205.251.233.51:16099]
 by smtpin.naws.us-west-2.prod.farcaster.email.amazon.dev [10.0.41.20:2525] with esmtp (Farcaster)
 id be34560b-e216-4c5e-936b-fc92b3fc08d4; Wed, 16 Dec 2026 10:14:35 +0000 (UTC)
X-Farcaster-Flow-ID: be34560b-e216-4c5e-936b-fc92b3fc08d4
Received: from EX19D001UWA001.ant.amazon.com (10.13.138.214) by
 EX19MTAUWC002.ant.amazon.com (10.250.64.143) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_128_CBC_SHA) id 15.2.2562.57;
 Wed, 16 Dec 2026 10:14:34 +0000
Received: from ip-10-253-83-51.amazon.com (172.19.99.218) by
 EX19D001UWA001.ant.amazon.com (10.13.138.214) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_128_CBC_SHA) id 15.2.2562.57;
 Wed, 16 Dec 2026 10:14:31 +0000
From: Alexander Graf <graf@amazon.com>
To: Greg Kroah-Hartman <gregkh@linuxfoundation.org>, Arnd Bergmann
	<arnd@arndb.de>
CC: The AWS Nitro Enclaves Team <aws-nitro-enclaves-devel@amazon.com>,
	Jonathan Corbet <corbet@lwn.net>, Shuah Khan <skhan@linuxfoundation.org>,
	Randy Dunlap <rdunlap@infradead.org>, Marek Szyprowski
	<m.szyprowski@samsung.com>, Robin Murphy <robin.murphy@arm.com>,
	<linux-kernel@vger.kernel.org>, <linux-doc@vger.kernel.org>,
	<iommu@lists.linux.dev>, Paolo Bonzini <pbonzini@redhat.com>, "Stefano
 Garzarella" <sgarzare@redhat.com>, Stefan Hajnoczi <stefanha@redhat.com>,
	Andrew Morton <akpm@linux-foundation.org>, David Hildenbrand
	<david@kernel.org>, Mike Rapoport <rppt@kernel.org>, <diapop@amazon.com>,
	<mancio@amazon.com>, <mknaust@amazon.com>, <nh-open-source@amazon.com>,
	<kvm@vger.kernel.org>, <virtualization@lists.linux.dev>, <linux-mm@kvack.org>
Subject: [PATCH v2 32/40] nitro_enclaves: Add NE_SET_VRING_CALL
Date: Wed, 16 Dec 2026 09:55:08 +0000
Message-ID: <148d6bb74d15c64c102ef08d5badcb67795862e8.1797067768.git.graf@amazon.com>
X-Mailer: git-send-email 2.47.1
In-Reply-To: <cover.1797062402.git.graf@amazon.com>
References: <cover.1797062402.git.graf@amazon.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
Content-Type: text/plain
X-ClientProxiedBy: EX19D031UWA004.ant.amazon.com (10.13.139.19) To
 EX19D001UWA001.ant.amazon.com (10.13.138.214)
X-Rspamd-Server: rspam02
X-Rspam-User:
X-Spam-Status: No, score=-20.5 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,UNPARSEABLE_RELAY,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Stat-Signature: s1ebwqmqbnrirzpkkdbjzrxqn444b8zw
X-Rspamd-Queue-Id: E8E5216000A
X-HE-Tag: 1797416076-15251
X-HE-Meta: U2FsdGVkX18wrd9ES0tHtNevGNGuD9VWlNiSi+LOjZK2Pref98GeqSVHhgrLbny85vqYbKAUAxCkWZ+5jX8iWM/ZTXL0R8SQT8MF+XscukrOSSR2HJdtnDI5icrLNlEv3fys0x7epCHzTDWIY7rIPciBUw/5DVWJtItuAOqutEvKLj+r74PDCF4/7Vilxv/MW4SQfkfzIhtwdN3qOxN3yVuJtoBKZvfz/x9CoObZ42M5IMg4Wy2up5YA1SYXJYXL4VW0F5B7laf8iakYiH3IFNAauXpgbpCBBHF1scYWxEHqATlauWYyg32IbFtkVEUalzpqY7YongF74DsZbuPj+NJshjDjCxavPwB3f3FfSbWzGj7UJBKDWHengwU4IVsXyCSWPTSRKccAVrkjie0yPcLVdijqxiphuYBNMb4k12Onzyw0RZGInheYZ/laCe8cRkxwSuTYmHKQXYlCKlaNJoAw6vKFSPKMjNmpW/IZj/N0FNgfCrxOv1BSI4LSFwM6V+dx1cX5UFIqvmJ7TbIvXBm45GucMCX59AWA5FQFDT8Wv5lPniNz9ZGGN6ypuiB3Kyc1QF1QkrUVFhbFASFmj/9OFA3bCxrbSWWYMuftp9HA9i8sxY9MkCwgfXSeMjg6Q3cvMp4QDWeBMO4I5tvi0MGo/KmvraLMTq7ybaSi2gna5kwXYk9bwshecVFLGShTby+pSrWpqWXDeBrq5dwWEpWSKx9XHaHpGMHOgxgI6rgTE9P1mUJlD27K8ciyDwzs97r+nzZrBrOhg6DDqJMH9Gpwemwqy4dUipp3h9BjRQfqh0pMUVLhBZl/QYmWvIfseYjbtqETw7iudDdb2AIH81veSVdl8+Bbu+UI/MY1TmJrkmrDzM3w5eVqtr/WvbfV+hJvgiN6VWJdZdeH1ySXJMMv/3kS4IPZVZQtYe3zoSy4PreHwQ9JZ/N/tf9gAmmqY+19EBP/+UchsfuRIpS
 h0cwYgef
 JwLdH0oyuymxYnB9FQlGob0kyJKWxUCWwxvv8vUUmZTXm6mbnMVSYmAx5VMcSER0O29037lJtDxGjsRNcpVLTuQ2BR39po/L7XZmLIqZp7utQBe79ET75O0AKjIGG4g89sVNPgqguYQ2eIBbWFdYV8WIKgsDxrrki8t89iL3C3d3RexM7uPIDYpl+uI6yh1Jfd7TNxqNISZegKACyAent+CUbYEjW0FhkhcVBghNmamKqjK6wjWq8Ucv+i0GAlZ7RlXhr/9piQuRrhyCwQRpZwIJLTMZeDObpvEyvIFJSZ/NgmMwe1AV3ZmwcSoT2tqb4CUkhGP/uv3wJ+lYY4q3A1mfa0l/CTxMNgvqCEpB1ozk6z0ON9dkpRnxbmRaogNJxVAUXbnRKwBXFwKVUpdTPPbWzf6e2ThaqNRfT25mX+j/qr4SHGClT45ng54z/e2yz9qj7Wvz6sUvd5fPD1DMsH8Bp2aPfj25qPyGhc65Y+z97MCGlJMJaFOrloyuWpIm47aIC9YuxTAHIQKcEYOxXsGJK9Z1JqDiJ9qRuXtjU9BbzKgJVJF69XPkCxWV2iebf5e1xAEVyv2EaWemNPNVVXII8hOyFhznJOwgTBj9vBHkbGPiBcDMW/yQ0lkNPPolupmnxh4V+7Gt4vvZc1yTZ6puxubfPekKB6Xnr4LxmyhWTLSV9H8YVAAoTq0TxX/d0AOuo1yr+VqTPtah5sR1U6s67bsFGRj3rc6j4iGKwbj1klUeIIvE/5Fvrkc6CnS5e9L0njjSz79ik6drgB/f3o8jhfAKXIidsLnTGeAyIiIISONdPLFC7q9YvOFGdFhmIiLOMrh1O30L0oVBHdGoM4tVWnzF/tAh8Jk2ZSoIYLMJ6aLbVIp82y53dO/B+RyviN+JlOBbQkt+1LfwPMjx3vb2klCjVf3KZ2Ko4
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Nitro Sandboxes let a device backend in the parent tell the sandbox that
a virtqueue has data waiting. Give user space a path to trigger this by
signalling an eventfd. The driver then turns that signal into a write
to the doorbell of the queue.

Add NE_SET_VRING_CALL, which binds an eventfd to a doorbell offset that
NE_ADD_DEVICE reported to the same enclave.

Signed-off-by: Alexander Graf <graf@amazon.com>
---
 drivers/virt/nitro_enclaves/ne_misc_dev.c | 357 +++++++++++++++++++++-
 drivers/virt/nitro_enclaves/ne_misc_dev.h |  33 +-
 include/uapi/linux/nitro_enclaves.h       |  52 ++++
 3 files changed, 434 insertions(+), 8 deletions(-)

diff --git a/drivers/virt/nitro_enclaves/ne_misc_dev.c b/drivers/virt/nitro_enclaves/ne_misc_dev.c
index daee939c75e7c..03286cc49551e 100644
--- a/drivers/virt/nitro_enclaves/ne_misc_dev.c
+++ b/drivers/virt/nitro_enclaves/ne_misc_dev.c
@@ -2272,6 +2272,328 @@ static void ne_enclave_remove_all_notify_binding_entries(struct ne_enclave *ne_e
 	}
 }
 
+/**
+ * ne_doorbell_write() - Ring the doorbell of the virtqueue of a binding.
+ * @binding:	Doorbell binding with its doorbell address set.
+ *
+ * Context: Process context or interrupt context.
+ */
+static void ne_doorbell_write(struct ne_doorbell_binding *binding)
+{
+	iowrite16(binding->offset / sizeof(u16), binding->doorbell);
+}
+
+/**
+ * ne_doorbell_ring() - Ring the doorbell of the virtqueue an eventfd is bound
+ *			to.
+ * @wait:	Wait queue entry of the binding, sitting on the eventfd.
+ * @mode:	Wake up mode, unused.
+ * @sync:	Wake up sync flag, unused.
+ * @key:	Poll events the eventfd has woken up for.
+ *
+ * Context: Process context or interrupt context.
+ * Return: 0, so that the entry keeps sitting on the eventfd.
+ */
+static int ne_doorbell_ring(wait_queue_entry_t *wait, unsigned int mode,
+			    int sync, void *key)
+{
+	struct ne_doorbell_binding *binding = NULL;
+	u64 cnt = 0;
+
+	if (!(key_to_poll(key) & EPOLLIN))
+		return 0;
+
+	binding = container_of(wait, struct ne_doorbell_binding, wait);
+
+	eventfd_ctx_do_read(binding->ctx, &cnt);
+
+	ne_doorbell_write(binding);
+
+	return 0;
+}
+
+/**
+ * ne_doorbell_queue_proc() - Put the wait queue entry of a doorbell binding on
+ *			      the wait queue of its eventfd.
+ * @file:	Eventfd the binding is being armed on.
+ * @wqh:	Wait queue head of the eventfd.
+ * @pt:		Poll table of the binding.
+ *
+ * Context: Process context.
+ */
+static void ne_doorbell_queue_proc(struct file *file, wait_queue_head_t *wqh,
+				   poll_table *pt)
+{
+	struct ne_doorbell_binding *binding = NULL;
+
+	binding = container_of(pt, struct ne_doorbell_binding, pt);
+
+	binding->wqh = wqh;
+
+	add_wait_queue(wqh, &binding->wait);
+}
+
+/**
+ * ne_doorbell_arm() - Have a signal of an eventfd ring the doorbell of a
+ *		       binding.
+ * @binding:	Doorbell binding with its eventfd and doorbell address set.
+ * @file:	Eventfd of the binding.
+ *
+ * Context: Process context. This function is called with the ne_enclave mutex
+ *	    held.
+ */
+static void ne_doorbell_arm(struct ne_doorbell_binding *binding,
+			    struct file *file)
+{
+	__poll_t mask = 0;
+
+	init_waitqueue_func_entry(&binding->wait, ne_doorbell_ring);
+	init_poll_funcptr(&binding->pt, ne_doorbell_queue_proc);
+
+	mask = vfs_poll(file, &binding->pt);
+
+	/*
+	 * Ring for a signal the eventfd was already carrying. The count stays
+	 * on the eventfd for the wake up path to take, which runs with the
+	 * lock eventfd_ctx_do_read() needs held.
+	 */
+	if (mask & EPOLLIN)
+		ne_doorbell_write(binding);
+}
+
+/**
+ * ne_doorbell_disarm() - Stop a signal of an eventfd from ringing the doorbell
+ *			  of a binding and give up the eventfd.
+ * @binding:	Armed doorbell binding.
+ *
+ * Context: Process context. This function is called with the ne_enclave mutex
+ *	    held.
+ */
+static void ne_doorbell_disarm(struct ne_doorbell_binding *binding)
+{
+	remove_wait_queue(binding->wqh, &binding->wait);
+
+	eventfd_ctx_put(binding->ctx);
+}
+
+/**
+ * ne_doorbell_binding_remove() - Remove one doorbell binding from the enclave
+ *				  that owns it.
+ * @binding:	Doorbell binding of the enclave.
+ *
+ * Context: Process context. This function is called with the ne_enclave mutex
+ *	    held.
+ */
+static void ne_doorbell_binding_remove(struct ne_doorbell_binding *binding)
+{
+	ne_doorbell_disarm(binding);
+
+	list_del(&binding->doorbell_binding_list_entry);
+
+	kfree(binding);
+}
+
+/**
+ * ne_enclave_remove_all_doorbell_binding_entries() - Remove all the doorbell
+ *						     binding entries from the
+ *						     enclave data structure.
+ * @ne_enclave:	Private data associated with the current enclave.
+ *
+ * Context: Process context. This function is called with the ne_enclave mutex
+ *	    held.
+ */
+static void ne_enclave_remove_all_doorbell_binding_entries(struct ne_enclave *ne_enclave)
+{
+	struct ne_doorbell_binding *binding = NULL;
+	struct ne_doorbell_binding *binding_tmp = NULL;
+
+	list_for_each_entry_safe(binding, binding_tmp,
+				 &ne_enclave->doorbell_bindings,
+				 doorbell_binding_list_entry)
+		ne_doorbell_binding_remove(binding);
+}
+
+/**
+ * ne_del_vring_call() - Release the eventfd bound to the doorbell of an enclave
+ *			 virtqueue.
+ * @ne_enclave:		Private data associated with the current enclave.
+ * @doorbell_offset:	Offset the NE PCI device gave the doorbell of the
+ *			virtqueue in the doorbell window.
+ *
+ * Context: Process context.
+ * Return:
+ * * 0 on success.
+ * * Negative return value on failure.
+ */
+static int ne_del_vring_call(struct ne_enclave *ne_enclave, u16 doorbell_offset)
+{
+	struct ne_doorbell_binding *binding = NULL;
+	struct ne_doorbell_binding *entry = NULL;
+	int rc;
+
+	rc = mutex_lock_killable(&ne_enclave->enclave_info_mutex);
+	if (rc)
+		return rc;
+
+	list_for_each_entry(entry, &ne_enclave->doorbell_bindings,
+			    doorbell_binding_list_entry) {
+		if (entry->offset == doorbell_offset) {
+			binding = entry;
+
+			break;
+		}
+	}
+
+	if (!binding) {
+		mutex_unlock(&ne_enclave->enclave_info_mutex);
+
+		return -ENOENT;
+	}
+
+	ne_doorbell_binding_remove(binding);
+
+	mutex_unlock(&ne_enclave->enclave_info_mutex);
+
+	return 0;
+}
+
+/**
+ * ne_enclave_owns_doorbell() - Check that NE_ADD_DEVICE reported a doorbell
+ *				offset to an enclave.
+ * @ne_enclave :	Private data associated with the current enclave.
+ * @offset:		Doorbell offset to look for.
+ *
+ * Context: Process context. This function is called with the ne_enclave mutex
+ *	    held.
+ * Return: true if one of the enclave's devices has the doorbell.
+ */
+static bool ne_enclave_owns_doorbell(struct ne_enclave *ne_enclave, u16 offset)
+{
+	struct ne_device_wiring *dev = NULL;
+	unsigned int i = 0;
+
+	list_for_each_entry(dev, &ne_enclave->devices, list_entry)
+		for (i = 0; i < dev->num_vqs; i++)
+			if (dev->doorbell_offset[i] == offset)
+				return true;
+
+	return false;
+}
+
+/**
+ * ne_set_vring_call() - Bind an eventfd to the doorbell of an enclave
+ *			 virtqueue, or release the binding on that doorbell.
+ * @ne_enclave:		Private data associated with the current enclave.
+ * @vring_call:	The doorbell and the eventfd, or the doorbell alone when the
+ *		eventfd is NE_EVENTFD_UNBIND.
+ *
+ * Context: Process context.
+ * Return:
+ * * 0 on success.
+ * * Negative return value on failure.
+ */
+static int ne_set_vring_call(struct ne_enclave *ne_enclave,
+			     struct ne_vring_call *vring_call)
+{
+	struct ne_pci_dev *ne_pci_dev = ne_devs.ne_pci_dev;
+	struct ne_doorbell_binding *binding = NULL;
+	struct ne_doorbell_binding *entry = NULL;
+	struct eventfd_ctx *ctx = NULL;
+	bool rebind = false;
+	int rc = -EINVAL;
+
+	if (vring_call->reserved)
+		return -EINVAL;
+
+	if (!ne_pci_dev->doorbell_base)
+		return -EOPNOTSUPP;
+
+	if (ne_pci_dev->doorbell_len < sizeof(u16) ||
+	    vring_call->doorbell_offset > ne_pci_dev->doorbell_len - sizeof(u16))
+		return -EINVAL;
+
+	/*
+	 * An unaligned MMIO access is undefined on some of the architectures
+	 * the driver builds for.
+	 */
+	if (!IS_ALIGNED(vring_call->doorbell_offset, sizeof(u16)))
+		return -EINVAL;
+
+	if (vring_call->fd == NE_EVENTFD_UNBIND)
+		return ne_del_vring_call(ne_enclave, vring_call->doorbell_offset);
+
+	/*
+	 * Take the eventfd from the file the fd resolves to and arm the
+	 * binding on that same file, so that the eventfd a signal arrives on
+	 * is the eventfd the binding rings for.
+	 */
+	CLASS(fd, f)(vring_call->fd);
+	if (fd_empty(f))
+		return -EBADF;
+
+	ctx = eventfd_ctx_fileget(fd_file(f));
+	if (IS_ERR(ctx))
+		return PTR_ERR(ctx);
+
+	rc = mutex_lock_killable(&ne_enclave->enclave_info_mutex);
+	if (rc)
+		goto put_ctx;
+
+	/*
+	 * The doorbell window spans the whole NE PCI device, so an enclave only
+	 * binds the doorbells NE_ADD_DEVICE reported to it.
+	 */
+	if (!ne_enclave_owns_doorbell(ne_enclave, vring_call->doorbell_offset)) {
+		rc = -EINVAL;
+
+		goto unlock_mutex;
+	}
+
+	list_for_each_entry(entry, &ne_enclave->doorbell_bindings,
+			    doorbell_binding_list_entry) {
+		if (entry->offset == vring_call->doorbell_offset) {
+			rebind = true;
+
+			break;
+		}
+	}
+
+	if (rebind) {
+		binding = entry;
+
+		ne_doorbell_disarm(binding);
+	} else {
+		binding = kzalloc_obj(*binding);
+		if (!binding) {
+			rc = -ENOMEM;
+
+			goto unlock_mutex;
+		}
+
+		binding->doorbell = ne_pci_dev->doorbell_base +
+				    vring_call->doorbell_offset;
+		binding->offset = vring_call->doorbell_offset;
+
+		list_add(&binding->doorbell_binding_list_entry,
+			 &ne_enclave->doorbell_bindings);
+	}
+
+	binding->ctx = ctx;
+
+	ne_doorbell_arm(binding, fd_file(f));
+
+	mutex_unlock(&ne_enclave->enclave_info_mutex);
+
+	return 0;
+
+unlock_mutex:
+	mutex_unlock(&ne_enclave->enclave_info_mutex);
+put_ctx:
+	eventfd_ctx_put(ctx);
+
+	return rc;
+}
+
 /**
  * ne_enclave_do_ioctl() - Ioctl function provided by the enclave file.
  * @file:	File associated with this ioctl function.
@@ -2751,6 +3073,22 @@ static long ne_enclave_do_ioctl(struct file *file, unsigned int cmd, unsigned lo
 		return ne_set_notify_eventfd(ne_enclave, &args);
 	}
 
+	case NE_EA_IOCTL(NE_SET_VRING_CALL): {
+		struct ne_vring_call __user *uargs = (void __user *)arg;
+		unsigned int usize = _IOC_SIZE(cmd);
+		struct ne_vring_call args;
+		int rc;
+
+		if (usize < offsetofend(struct ne_vring_call, doorbell_offset))
+			return -EINVAL;
+
+		rc = copy_struct_from_user(&args, sizeof(args), uargs, usize);
+		if (rc)
+			return rc;
+
+		return ne_set_vring_call(ne_enclave, &args);
+	}
+
 	default:
 		return -ENOTTY;
 	}
@@ -2938,12 +3276,15 @@ int ne_enclave_free_slot(struct ne_pci_dev *ne_pci_dev,
 			   &cmd_reply, sizeof(cmd_reply));
 
 	/*
-	 * The notify index of a queue belongs to the slot, so the device is free
-	 * to give it to another enclave once the slot is freed. Take the
-	 * bindings of this enclave out of the xarray the handler looks them up
-	 * in before that, or a bind for the reissued index finds the entry
-	 * still taken. This happens whether or not the stop went through,
-	 * because an unbind of the device tears the multiplexer down next.
+	 * The notify index of a queue and the offset of its doorbell belong to
+	 * the slot, so the device is free to give either to another enclave once
+	 * the slot is freed. Take the bindings of this enclave out of the xarray
+	 * the handler looks them up in, and off the eventfds that ring their
+	 * doorbells, before that. Otherwise a bind for the reissued index finds
+	 * the entry still taken, and a signal on an eventfd left armed rings a
+	 * doorbell the device has given away. This happens whether or not the
+	 * stop went through, because an unbind of the device tears the
+	 * multiplexer and the doorbell window down next.
 	 *
 	 * A handler that looked up a binding of this enclave before it was
 	 * erased here can still be running. Were the index reissued under it,
@@ -2957,6 +3298,8 @@ int ne_enclave_free_slot(struct ne_pci_dev *ne_pci_dev,
 		synchronize_rcu();
 	}
 
+	ne_enclave_remove_all_doorbell_binding_entries(ne_enclave);
+
 	if (rc < 0)
 		return rc;
 
@@ -3248,6 +3591,7 @@ static int ne_create_vm_ioctl(struct ne_pci_dev *ne_pci_dev, u64 flags,
 	ne_enclave->max_mem_regions = cmd_reply.alloc.mem_regions;
 	INIT_LIST_HEAD(&ne_enclave->contig_regions_list);
 	INIT_LIST_HEAD(&ne_enclave->device_regions_list);
+	INIT_LIST_HEAD(&ne_enclave->doorbell_bindings);
 	INIT_LIST_HEAD(&ne_enclave->mem_regions_list);
 	ne_enclave->mm = current->mm;
 	ne_enclave->slot_uid = cmd_reply.alloc.slot_uid;
@@ -5144,6 +5488,7 @@ static int ne_add_device_ioctl(struct ne_enclave *ne_enclave,
 		args->vq_info[i].doorbell_offset = wiring[i].doorbell_offset;
 
 		dev->notify_index[i] = wiring[i].notify_index;
+		dev->doorbell_offset[i] = wiring[i].doorbell_offset;
 	}
 
 	args->device_uid = cmd_reply.add_device.device_uid;
diff --git a/drivers/virt/nitro_enclaves/ne_misc_dev.h b/drivers/virt/nitro_enclaves/ne_misc_dev.h
index f1a2aac1a2312..6137aa9ea74e5 100644
--- a/drivers/virt/nitro_enclaves/ne_misc_dev.h
+++ b/drivers/virt/nitro_enclaves/ne_misc_dev.h
@@ -7,12 +7,14 @@
 #define _NE_MISC_DEV_H_
 
 #include <linux/cpumask.h>
+#include <linux/eventfd.h>
 #include <linux/list.h>
 #include <linux/miscdevice.h>
 #include <linux/mm.h>
 #include <linux/mutex.h>
 #include <linux/pci.h>
 #include <linux/rwsem.h>
+#include <linux/poll.h>
 #include <linux/wait.h>
 
 #include "ne_pci_dev.h"
@@ -120,12 +122,14 @@ struct ne_mem_region {
  * @info_notify_index:	Notification the enclave raises when it has changed
  *			the info page of the device.
  * @notify_index:	Notify index of each virtqueue of the device.
+ * @doorbell_offset:	Doorbell offset of each virtqueue of the device.
  */
 struct ne_device_wiring {
 	struct list_head	list_entry;
 	u32			num_vqs;
 	u32			info_notify_index;
 	u32			notify_index[NE_MAX_VQS_PER_DEVICE];
+	u16			doorbell_offset[NE_MAX_VQS_PER_DEVICE];
 };
 
 /**
@@ -140,8 +144,32 @@ struct ne_notify_binding {
 	unsigned long		notify_index;
 };
 
+/**
+ * struct ne_doorbell_binding - Entry in the list of enclave doorbell bindings.
+ * @ctx:			Eventfd whose signal rings the doorbell.
+ * @doorbell:			Address of the doorbell in the doorbell window.
+ * @doorbell_binding_list_entry: Entry in the list of enclave doorbell
+ *				bindings.
+ * @offset:			Offset of the doorbell in the doorbell window.
+ * @pt:				Poll table that registers @wait on the eventfd.
+ * @wait:			Wait queue entry woken up when the eventfd is
+ *				signalled.
+ * @wqh:			Wait queue head of the eventfd @wait sits on.
+ */
+struct ne_doorbell_binding {
+	struct eventfd_ctx	*ctx;
+	void __iomem		*doorbell;
+	struct list_head	doorbell_binding_list_entry;
+	u16			offset;
+	poll_table		pt;
+	wait_queue_entry_t	wait;
+	wait_queue_head_t	*wqh;
+};
+
 /**
  * struct ne_enclave - Per-enclave data used for enclave lifetime management.
+ * @doorbell_bindings:		List of the virtqueue doorbells this enclave has
+ *				bound an eventfd to.
  * @enclave_info_mutex :	Mutex for accessing this internal state.
  * @detached:			The NE PCI device the enclave was created on is
  *				gone. Written with ne_devs.lock held for writing.
@@ -174,8 +202,8 @@ struct ne_notify_binding {
  *				an eventfd to.
  * @devices:			List of struct ne_device_wiring, one for each device
  *				%NE_ADD_DEVICE gave the enclave. The notify indices
- *				in it are the only ones the enclave may bind an
- *				eventfd to.
+ *				and doorbell offsets in it are the only ones the
+ *				enclave may bind an eventfd to.
  * @max_mem_regions:		The maximum number of memory regions that can be
  *				handled by the hypervisor.
  * @mem_regions_list:		Enclave user space memory regions list.
@@ -199,6 +227,7 @@ struct ne_notify_binding {
  * @vcpu_ids:			Cpumask of the vCPUs that are set for the enclave.
  */
 struct ne_enclave {
+	struct list_head	doorbell_bindings;
 	struct mutex		enclave_info_mutex;
 	bool			detached;
 	bool			slot_freed;
diff --git a/include/uapi/linux/nitro_enclaves.h b/include/uapi/linux/nitro_enclaves.h
index 9c8b5e620180f..0c7123e8be231 100644
--- a/include/uapi/linux/nitro_enclaves.h
+++ b/include/uapi/linux/nitro_enclaves.h
@@ -1149,4 +1149,56 @@ struct ne_notify_eventfd {
 	__u32	notify_index;
 };
 
+/**
+ * NE_SET_VRING_CALL - The command is used to bind an eventfd to the doorbell
+ *		       of one enclave virtqueue. When the eventfd is signalled,
+ *		       the driver rings the doorbell and the enclave learns that
+ *		       the queue has data waiting for it. The caller names the
+ *		       doorbell by the offset %NE_ADD_DEVICE reported for it in
+ *		       @vq_info, and the driver takes no other offset. A
+ *		       doorbell the caller has already bound is rebound to the
+ *		       new eventfd, and %NE_EVENTFD_UNBIND releases the binding
+ *		       the caller holds on the doorbell. The ioctl can be
+ *		       invoked on the enclave fd.
+ *
+ * Context: Process context.
+ * Return:
+ * * 0					- Logic successfully completed.
+ * * -1					- There was a failure in the ioctl logic.
+ * On failure, errno is set to:
+ * * ENODEV				- The NE PCI device is not available.
+ * * EFAULT				- Argument read failure.
+ * * EOPNOTSUPP				- The NE PCI device offers no doorbells.
+ * * EINVAL				- The argument is shorter than
+ *					  @doorbell_offset, the offset is not that
+ *					  of a doorbell in the window the device
+ *					  offers, %NE_ADD_DEVICE did not report
+ *					  it to this enclave, @reserved is not
+ *					  zero, or the given fd is not an eventfd.
+ * * EBADF				- There is no open file for the given fd, which
+ *					  is the case for every negative fd other
+ *					  than %NE_EVENTFD_UNBIND.
+ * * E2BIG				- The argument is longer than this kernel knows
+ *					  about and the excess is not all zero.
+ * * ENOMEM				- Memory allocation failure.
+ * * ENOENT				- The caller holds no binding on the doorbell to
+ *					  release.
+ */
+#define NE_SET_VRING_CALL		_IOW(0xAE, 0x27, struct ne_vring_call)
+
+/**
+ * struct ne_vring_call - Eventfd that rings an enclave virtqueue doorbell (in).
+ * @fd:			Eventfd whose signal rings the doorbell, or
+ *			%NE_EVENTFD_UNBIND to release the binding on the
+ *			doorbell (in).
+ * @doorbell_offset:	Offset the NE PCI device gave the doorbell of the
+ *			virtqueue in the doorbell window (in).
+ * @reserved:		Must be zero (in).
+ */
+struct ne_vring_call {
+	__s32	fd;
+	__u16	doorbell_offset;
+	__u16	reserved;
+};
+
 #endif /* _UAPI_LINUX_NITRO_ENCLAVES_H_ */
-- 
2.47.1


